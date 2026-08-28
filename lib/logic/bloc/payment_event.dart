abstract class PaymentEvent {}

class ProcessPaymentEvent extends PaymentEvent {
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final String amount;

  ProcessPaymentEvent({
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
    required this.amount,
  });
}

class ResetPaymentEvent extends PaymentEvent {}