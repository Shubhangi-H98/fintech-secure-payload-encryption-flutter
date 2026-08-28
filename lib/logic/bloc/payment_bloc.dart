import 'dart:convert';
import 'dart:developer' as dev;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/services/encryption_service.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(PaymentInitialState()) {
    on<ProcessPaymentEvent>(_onProcessPayment);
    on<ResetPaymentEvent>((event, emit) => emit(PaymentInitialState()));
  }

  Future<void> _onProcessPayment(
      ProcessPaymentEvent event,
      Emitter<PaymentState> emit,
      ) async {
    emit(PaymentLoadingState());

    try {
      final rawMap = {
        'cardNumber': event.cardNumber,
        'expiry': event.expiryDate,
        'cvv': event.cvv,
        'amount': event.amount,
      };
      final rawJson = jsonEncode(rawMap);
      dev.log('Plaintext Payload: $rawJson', name: 'Security');

      final encryptedCiphertext = EncryptionService.encryptPayload(rawJson);
      dev.log('Ciphertext: $encryptedCiphertext', name: 'Security');

      await Future.delayed(const Duration(milliseconds: 1200));

      final mockResponse = jsonEncode({
        'status': 'SUCCESS',
        'txId': 'TXN_${DateTime.now().millisecondsSinceEpoch}',
      });
      dev.log('Server Response: $mockResponse', name: 'Security');

      emit(PaymentSuccessState(
        rawJsonPayload: rawJson,
        encryptedPayload: encryptedCiphertext,
        serverResponse: mockResponse,
      ));
    } catch (e) {
      dev.log('Error: ${e.toString()}', name: 'Security');
      emit(PaymentFailureState('Transaction processing failed: ${e.toString()}'));
    }
  }
}