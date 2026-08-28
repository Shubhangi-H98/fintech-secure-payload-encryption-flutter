import '../models/transaction_model.dart';

abstract class PaymentRepository {
  Future<TransactionModel> submitEncryptedTransaction(String encryptedCiphertext);
}

class PaymentRepositoryImpl implements PaymentRepository {
  @override
  Future<TransactionModel> submitEncryptedTransaction(String encryptedCiphertext) async {
    await Future.delayed(const Duration(milliseconds: 1200));

    final responseMap = {
      'status': 'SUCCESS',
      'txId': 'TXN_${DateTime.now().millisecondsSinceEpoch}',
      'message': 'Encrypted payload verified and processed.',
      'statusCode': 200,
    };

    return TransactionModel.fromJson(responseMap);
  }
}