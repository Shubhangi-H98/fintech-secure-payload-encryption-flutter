import 'dart:convert';
import 'dart:developer' as dev;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/services/encryption_service.dart';
import '../../data/repository/payment_repository.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository _repository;

  PaymentBloc({PaymentRepository? repository})
      : _repository = repository ?? PaymentRepositoryImpl(),
        super(PaymentInitialState()) {
    on<ProcessPaymentEvent>(_onProcessPayment);
    on<ResetPaymentEvent>((event, emit) => emit(PaymentInitialState()));
  }

  Future<void> _onProcessPayment(
      ProcessPaymentEvent event,
      Emitter<PaymentState> emit,
      ) async {
    emit(PaymentLoadingState());

    try {
      // 1. Serialization
      final rawMap = {
        'cardNumber': event.cardNumber,
        'expiry': event.expiryDate,
        'cvv': event.cvv,
        'amount': event.amount,
      };
      final rawJson = jsonEncode(rawMap);
      dev.log('Plaintext Payload: $rawJson', name: 'Security');

      // 2. Encryption
      final encryptedCiphertext = EncryptionService.encryptPayload(rawJson);
      dev.log('Ciphertext: $encryptedCiphertext', name: 'Security');

      // 3. Network Dispatch & Typed Response
      final response = await _repository.submitEncryptedTransaction(encryptedCiphertext);
      dev.log(
        'Server Response [${response.statusCode}]: status=${response.status}, txId=${response.transactionId}',
        name: 'Security',
      );

      emit(PaymentSuccessState(
        rawJsonPayload: rawJson,
        encryptedPayload: encryptedCiphertext,
        serverResponse: jsonEncode(response.toJson()),
      ));
    } catch (e) {
      dev.log('Transaction Error: ${e.toString()}', name: 'Security');
      emit(PaymentFailureState('Transaction processing failed: ${e.toString()}'));
    }
  }
}