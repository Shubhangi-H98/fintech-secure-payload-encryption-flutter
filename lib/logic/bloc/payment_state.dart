abstract class PaymentState {
  final double currentBalance;
  PaymentState({this.currentBalance = 248950.00});
}

class PaymentInitialState extends PaymentState {
  PaymentInitialState({super.currentBalance});
}

class PaymentLoadingState extends PaymentState {
  PaymentLoadingState({super.currentBalance});
}

class PaymentSuccessState extends PaymentState {
  final String rawJsonPayload;
  final String encryptedPayload;
  final String serverResponse;

  PaymentSuccessState({
    required this.rawJsonPayload,
    required this.encryptedPayload,
    required this.serverResponse,
    required super.currentBalance,
  });
}

class PaymentFailureState extends PaymentState {
  final String errorMessage;

  PaymentFailureState(this.errorMessage, {super.currentBalance});
}