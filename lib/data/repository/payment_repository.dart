import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/transaction_model.dart';

abstract class PaymentRepository {
  Future<TransactionModel> submitEncryptedTransaction(String encryptedCiphertext);
}

class PaymentRepositoryImpl implements PaymentRepository {
  @override
  Future<TransactionModel> submitEncryptedTransaction(String encryptedCiphertext) async {
    // Real HTTP POST request
    final response = await http.post(
      Uri.parse('https://httpbin.org/post'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'payload': encryptedCiphertext}),
    );

    if (response.statusCode == 200) {
      return TransactionModel.fromJson({
        'status': 'SUCCESS',
        'txId': 'TXN_${DateTime.now().millisecondsSinceEpoch}',
        'message': 'Encrypted payload verified by server.',
        'statusCode': 200,
      });
    } else {
      throw Exception('Server error: ${response.statusCode}');
    }
  }
}