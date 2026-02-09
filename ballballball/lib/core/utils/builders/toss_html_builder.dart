/// Toss 결제 HTML 빌더
///
/// Toss Payments SDK를 사용하여 결제 화면을 표시하는 HTML을 생성합니다.
class TossHtmlBuilder {
  TossHtmlBuilder._();

  /// Toss 결제용 HTML 생성
  ///
  /// [clientKey]: Toss Payments 클라이언트 키
  /// [orderId]: 주문 ID
  /// [amount]: 결제 금액
  /// [dutchpayId]: 더치페이 ID (customerKey로 사용)
  /// [successUrl]: 결제 성공 시 리다이렉트 URL
  /// [failUrl]: 결제 실패 시 리다이렉트 URL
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
