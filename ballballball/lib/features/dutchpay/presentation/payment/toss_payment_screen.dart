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
import 'widgets/payment_error_view.dart';
import 'widgets/payment_loading_view.dart';

const _tossClientKey = String.fromEnvironment('TOSS_CLIENT_KEY');
const _successScheme = 'ballballball://payment/success';
const _failScheme = 'ballballball://payment/fail';

/// Toss 결제 화면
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
    _initPayment();
  }

  @override
  void dispose() {
    _deepLinkSub?.cancel();
    super.dispose();
  }

  void _listenDeepLinks() {
    final appLinks = AppLinks();
    _deepLinkSub = appLinks.uriLinkStream.listen(_handleDeepLink);
  }

  void _handleDeepLink(Uri uri) {
    final url = uri.toString();
    if (url.startsWith(_successScheme)) {
      _handleSuccess(uri);
    } else if (url.startsWith(_failScheme)) {
      _handleFail(uri);
    }
  }

  Future<void> _initPayment() async {
    if (_tossClientKey.isEmpty) {
      _setError('TOSS_CLIENT_KEY가 비어 있습니다.\n\nflutter run --dart-define=TOSS_CLIENT_KEY=test_gck_... 확인');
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
      _setError('결제 준비 실패: $e');
    }
  }

  void _setError(String message) {
    setState(() {
      _isPreparing = false;
      _errorMessage = message;
    });
  }

  void _setupWebView(String orderId, int amount) {
    final html = TossHtmlBuilder.build(
      clientKey: _tossClientKey,
      orderId: orderId,
      amount: amount,
      dutchpayId: widget.dutchpayId,
      successUrl: _successScheme,
      failUrl: _failScheme,
    );

    _webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(onNavigationRequest: _handleNavigation))
      ..loadHtmlString(html);
  }

  NavigationDecision _handleNavigation(NavigationRequest request) {
    final url = request.url;

    if (url.startsWith(_successScheme)) {
      _handleSuccess(Uri.parse(url));
      return NavigationDecision.prevent;
    }

    if (url.startsWith(_failScheme)) {
      _handleFail(Uri.parse(url));
      return NavigationDecision.prevent;
    }

    if (_isExternalScheme(url)) {
      _launchExternalUrl(url);
      return NavigationDecision.prevent;
    }

    return NavigationDecision.navigate;
  }

  bool _isExternalScheme(String url) {
    return !url.startsWith('http') && !url.startsWith('data:') && !url.startsWith('about:');
  }

  Future<void> _handleSuccess(Uri uri) async {
    final paymentKey = uri.queryParameters['paymentKey'] ?? '';
    final orderId = uri.queryParameters['orderId'] ?? '';
    final amount = int.tryParse(uri.queryParameters['amount'] ?? '') ?? widget.amount;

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
        await _navigateToSuccessScreen();
      } else {
        await _showFailScreen('결제 승인에 실패했습니다.');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isConfirming = false);
      await _showFailScreen('결제 승인 API 실패: $e');
    }
  }

  Future<void> _navigateToSuccessScreen() async {
    final success = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => PaymentSuccessScreen(dutchpayId: widget.dutchpayId)),
    );
    if (mounted) Navigator.of(context).pop(success ?? true);
  }

  Future<void> _handleFail(Uri uri) async {
    final code = uri.queryParameters['code'] ?? '';
    final message = uri.queryParameters['message'] ?? '결제 실패';
    await _showFailScreenWithRetry('$code\n$message');
  }

  Future<void> _showFailScreen(String message) async {
    await _showFailScreenWithRetry(message);
  }

  Future<void> _showFailScreenWithRetry(String message) async {
    final retry = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => PaymentFailScreen(errorMessage: message)),
    );

    if (!mounted) return;

    if (retry == true) {
      _retryPayment();
    } else {
      Navigator.of(context).pop(false);
    }
  }

  void _retryPayment() {
    setState(() {
      _isPreparing = true;
      _errorMessage = null;
    });
    _initPayment();
  }

  Future<void> _launchExternalUrl(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      if (url.startsWith('intent://')) {
        final fallback = _extractIntentFallbackUrl(url);
        if (fallback != null) {
          await launchUrl(Uri.parse(fallback), mode: LaunchMode.externalApplication);
        }
      }
    }
  }

  String? _extractIntentFallbackUrl(String intentUrl) {
    final fallbackPattern = RegExp(r'S\.browser_fallback_url=([^;]+)');
    final match = fallbackPattern.firstMatch(intentUrl);
    if (match != null) return Uri.decodeComponent(match.group(1)!);

    final packagePattern = RegExp(r'package=([^;]+)');
    final pkgMatch = packagePattern.firstMatch(intentUrl);
    if (pkgMatch != null) return 'market://details?id=${pkgMatch.group(1)!}';

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.close, color: AppColorStyles.black),
        onPressed: () => Navigator.of(context).pop(false),
      ),
      title: Text(
        '결제하기',
        style: KBODiaGothicTextStyle.medium(fontSize: 15, color: AppColorStyles.black),
      ),
      centerTitle: true,
      backgroundColor: AppColorStyles.white,
      elevation: 0,
      actions: [
        TextButton(
          onPressed: _handleTestComplete,
          child: Text(
            '테스트 완료',
            style: KBODiaGothicTextStyle.medium(fontSize: 13, color: AppColorStyles.primary100),
          ),
        ),
      ],
    );
  }

  void _handleTestComplete() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('결제 완료! (테스트)')),
    );
    Navigator.of(context).pop(true);
  }

  Widget _buildBody() {
    if (_errorMessage != null) {
      return PaymentErrorView(
        errorMessage: _errorMessage!,
        onRetry: _retryPayment,
        onCancel: () => Navigator.of(context).pop(false),
      );
    }

    if (_isPreparing) {
      return const PaymentLoadingView(message: '결제 준비 중...');
    }

    if (_isConfirming) {
      return const PaymentLoadingView(message: '결제 승인 처리 중...');
    }

    if (_webController != null) {
      return WebViewWidget(controller: _webController!);
    }

    return const SizedBox.shrink();
  }
}

/// Toss 결제 HTML 빌더
class TossHtmlBuilder {
  static String build({
    required String clientKey,
    required String orderId,
    required int amount,
    required int dutchpayId,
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
        const payment = tossPayments.payment({customerKey: "bbb_$dutchpayId"});
        await payment.requestPayment({
          method: "CARD",
          amount: {currency: "KRW", value: $amount},
          orderId: "$orderId",
          orderName: "더치페이 결제",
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
