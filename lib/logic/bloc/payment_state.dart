abstract class PaymentState {}

class PaymentInitialState extends PaymentState {}

class PaymentLoadingState extends PaymentState {}

class PaymentSuccessState extends PaymentState {
  final String rawJsonPayload;
  final String encryptedPayload;
  final String serverResponse;

  PaymentSuccessState({
    required this.rawJsonPayload,
    required this.encryptedPayload,
    required this.serverResponse,
  });
}

class PaymentFailureState extends PaymentState {
  final String errorMessage;

  PaymentFailureState(this.errorMessage);
}