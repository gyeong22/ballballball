import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import 'payment_fail_screen.dart';
import 'payment_success_screen.dart';

const _tossClientKey = String.fromEnvironment('TOSS_CLIENT_KEY');
const _successScheme = 'ballballball://payment/success';
const _failScheme = 'ballballball://payment/fail';

/// Toss 결제 화면
/// - prepare API → orderId 발급
/// - WebView로 Toss JS SDK 결제창 열기
/// - successUrl 리다이렉트 가로채서 paymentKey 추출
/// - confirm API 호출
/// - 결과를 pop(true/false)으로 반환
class TossPaymentScreen extends ConsumerStatefulWidget {
  final int dutchpayId;
  final int amount;

  const TossPaymentScreen({
    super.key,
    required this.dutchpayId,
    required this.amount,
  });

  @override
  ConsumerState<TossPaymentScreen> createState() => _TossPaymentScreenState();
}

class _TossPaymentScreenState extends ConsumerState<TossPaymentScreen> {
  WebViewController? _webController;
  bool _isPreparing = true;
  bool _isConfirming = false;
  String? _errorMessage;
  StreamSubscription<Uri>? _deepLinkSub;

  @override
  void initState() {
    super.initState();
    _listenDeepLinks();
    _init();
  }

  void _listenDeepLinks() {
    final appLinks = AppLinks();
    _deepLinkSub = appLinks.uriLinkStream.listen((uri) {
      final url = uri.toString();
      if (url.startsWith(_successScheme)) {
        _handleSuccess(uri);
      } else if (url.startsWith(_failScheme)) {
        _handleFail(uri);
      }
    });
  }

  @override
  void dispose() {
    _deepLinkSub?.cancel();
    super.dispose();
  }

  Future<void> _init() async {
    if (_tossClientKey.isEmpty) {
      setState(() {
        _isPreparing = false;
        _errorMessage = 'TOSS_CLIENT_KEY가 비어 있습니다.\n\n'
            'flutter run --dart-define=TOSS_CLIENT_KEY=test_gck_... 확인';
      });
      return;
    }

    try {
      final result = await ref
          .read(dutchpayRepositoryProvider)
          .preparePayment(dutchpayId: widget.dutchpayId);
      if (!mounted) return;

      _setupWebView(result.orderId, result.amount);
      setState(() => _isPreparing = false);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isPreparing = false;
        _errorMessage = '결제 준비 실패: $e';
      });
    }
  }

  void _setupWebView(String orderId, int amount) {
    final html = _buildTossHtml(
      clientKey: _tossClientKey,
      orderId: orderId,
      amount: amount,
      orderName: '더치페이 결제',
      successUrl: _successScheme,
      failUrl: _failScheme,
    );

    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final url = request.url;

            // successUrl 가로채기
            if (url.startsWith(_successScheme)) {
              _handleSuccess(Uri.parse(url));
              return NavigationDecision.prevent;
            }

            // failUrl 가로채기
            if (url.startsWith(_failScheme)) {
              _handleFail(Uri.parse(url));
              return NavigationDecision.prevent;
            }

            // intent://, market://, 카드사 앱 등 외부 스킴 처리
            if (!url.startsWith('http') && !url.startsWith('data:') && !url.startsWith('about:')) {
              _launchExternalUrl(url);
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadHtmlString(html);

    _webController = controller;
  }

  /// successUrl: ballballball://payment/success?paymentKey=...&orderId=...&amount=...
  Future<void> _handleSuccess(Uri uri) async {
    final paymentKey = uri.queryParameters['paymentKey'] ?? '';
    final orderId = uri.queryParameters['orderId'] ?? '';
    final amount =
        int.tryParse(uri.queryParameters['amount'] ?? '') ?? widget.amount;

    if (paymentKey.isEmpty || orderId.isEmpty) {
      setState(() => _errorMessage = 'paymentKey 또는 orderId가 없습니다.');
      return;
    }

    setState(() => _isConfirming = true);

    try {
      final result = await ref.read(dutchpayRepositoryProvider).confirmPayment(
            dutchpayId: widget.dutchpayId,
            paymentKey: paymentKey,
            orderId: orderId,
            amount: amount,
          );
      if (!mounted) return;

      if (result.isPaymentDone) {
        // 결제 성공 화면으로 이동
        final success = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PaymentSuccessScreen(dutchpayId: widget.dutchpayId),
          ),
        );
        if (mounted) {
          Navigator.of(context).pop(success ?? true);
        }
      } else {
        await _showFailScreen('결제 승인에 실패했습니다.');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isConfirming = false);
      await _showFailScreen('결제 승인 API 실패: $e');
    }
  }

  Future<void> _launchExternalUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // intent:// URL인 경우 fallback URL 추출 시도
      if (url.startsWith('intent://')) {
        final fallback = _extractIntentFallbackUrl(url);
        if (fallback != null) {
          await launchUrl(Uri.parse(fallback), mode: LaunchMode.externalApplication);
        }
      }
    }
  }

  String? _extractIntentFallbackUrl(String intentUrl) {
    // intent:// URL에서 S.browser_fallback_url 파라미터 추출
    final fallbackPattern = RegExp(r'S\.browser_fallback_url=([^;]+)');
    final match = fallbackPattern.firstMatch(intentUrl);
    if (match != null) {
      return Uri.decodeComponent(match.group(1)!);
    }
    // package 이름으로 마켓 URL 생성
    final packagePattern = RegExp(r'package=([^;]+)');
    final pkgMatch = packagePattern.firstMatch(intentUrl);
    if (pkgMatch != null) {
      return 'market://details?id=${pkgMatch.group(1)!}';
    }
    return null;
  }

  Future<void> _handleFail(Uri uri) async {
    final code = uri.queryParameters['code'] ?? '';
    final message = uri.queryParameters['message'] ?? '결제 실패';

    final retry = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PaymentFailScreen(
          errorMessage: '$code\n$message',
        ),
      ),
    );

    if (!mounted) return;

    if (retry == true) {
      // 다시 시도
      setState(() {
        _isPreparing = true;
        _errorMessage = null;
      });
      _init();
    } else {
      Navigator.of(context).pop(false);
    }
  }

  Future<void> _showFailScreen(String message) async {
    final retry = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PaymentFailScreen(errorMessage: message),
      ),
    );

    if (!mounted) return;

    if (retry == true) {
      setState(() {
        _isPreparing = true;
        _errorMessage = null;
      });
      _init();
    } else {
      Navigator.of(context).pop(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        title: Text('결제하기',
            style: KBODiaGothicTextStyle.medium(
                fontSize: 15, color: AppColorStyles.black)),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('결제 완료! (테스트)')));
              Navigator.of(context).pop(true);
            },
            child: Text('테스트 완료',
                style: KBODiaGothicTextStyle.medium(
                    fontSize: 13, color: AppColorStyles.primary100)),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_errorMessage != null) return _buildError();

    if (_isPreparing) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('결제 준비 중...'),
          ],
        ),
      );
    }

    if (_isConfirming) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('결제 승인 처리 중...'),
          ],
        ),
      );
    }

    if (_webController != null) {
      return WebViewWidget(controller: _webController!);
    }

    return const SizedBox.shrink();
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: KBODiaGothicTextStyle.medium(
                  fontSize: 13, color: const Color(0xFF7D7D7D)),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _errorMessage = null;
                  _isPreparing = true;
                });
                _init();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColorStyles.primary100,
                foregroundColor: AppColorStyles.white,
                elevation: 0,
              ),
              child: const Text('다시 시도'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('취소'),
            ),
          ],
        ),
      ),
    );
  }

  /// Toss JS SDK v2를 로드하고 결제를 요청하는 최소 HTML
  String _buildTossHtml({
    required String clientKey,
    required String orderId,
    required int amount,
    required String orderName,
    required String successUrl,
    required String failUrl,
  }) {
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <script src="https://js.tosspayments.com/v2/standard"></script>
  <style>
    body {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;
      font-family: -apple-system, sans-serif;
      background: #fff;
    }
    .loading { color: #999; font-size: 14px; }
  </style>
</head>
<body>
  <p class="loading">결제창을 불러오는 중...</p>
  <script>
    async function requestPayment() {
      try {
        const tossPayments = TossPayments("$clientKey");
        const payment = tossPayments.payment({customerKey: "bbb_${widget.dutchpayId}"});
        await payment.requestPayment({
          method: "CARD",
          amount: {currency: "KRW", value: $amount},
          orderId: "$orderId",
          orderName: "$orderName",
          successUrl: "$successUrl",
          failUrl: "$failUrl",
        });
      } catch(e) {
        document.body.innerHTML = '<p style="color:red;padding:20px;">' + e.message + '</p>';
      }
    }
    requestPayment();
  </script>
</body>
</html>
''';
  }
}
