import 'dart:convert';
import 'dart:developer' as dev;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/services/encryption_service.dart';
import '../../data/repository/payment_repository.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository _repository;
  double _balance = 248950.00;

  PaymentBloc({PaymentRepository? repository})
      : _repository = repository ?? PaymentRepositoryImpl(),
        super(PaymentInitialState(currentBalance: 248950.00)) {
    on<ProcessPaymentEvent>(_onProcessPayment);
    on<ResetPaymentEvent>((event, emit) => emit(PaymentInitialState(currentBalance: _balance)));
  }

  Future<void> _onProcessPayment(
      ProcessPaymentEvent event,
      Emitter<PaymentState> emit,
      ) async {
    emit(PaymentLoadingState(currentBalance: _balance));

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

      // 3. Network Dispatch
      final response = await _repository.submitEncryptedTransaction(encryptedCiphertext);
      
      // Update balance if successful
      final amountToSubtract = double.tryParse(event.amount) ?? 0.0;
      _balance -= amountToSubtract;

      emit(PaymentSuccessState(
        rawJsonPayload: rawJson,
        encryptedPayload: encryptedCiphertext,
        serverResponse: jsonEncode(response.toJson()),
        currentBalance: _balance,
      ));
    } catch (e) {
      dev.log('Transaction Error: ${e.toString()}', name: 'Security');
      emit(PaymentFailureState('Transaction processing failed: ${e.toString()}', currentBalance: _balance));
    }
  }
}