import 'package:fintech_encryption_poc/core/services/encryption_service.dart';
import 'package:fintech_encryption_poc/data/models/transaction_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EncryptionService Unit Tests', () {
    const samplePayload = '{"cardNumber":"4532890123456789","amount":"5000"}';

    test('Encryption should return non-empty Base64 ciphertext', () {
      final ciphertext = EncryptionService.encryptPayload(samplePayload);

      expect(ciphertext.isNotEmpty, true);
      expect(ciphertext, isNot(equals(samplePayload)));
    });

    test('Decryption of ciphertext should return original plaintext exactly', () {
      final ciphertext = EncryptionService.encryptPayload(samplePayload);
      final decryptedText = EncryptionService.decryptPayload(ciphertext);

      expect(decryptedText, equals(samplePayload));
    });

    test('Empty string encryption should safely return empty string', () {
      final result = EncryptionService.encryptPayload('');
      expect(result, equals(''));
    });
  });

  group('TransactionModel Unit Tests', () {
    test('fromJson should parse valid gateway map correctly', () {
      final rawMap = {
        'status': 'SUCCESS',
        'txId': 'TXN_123456',
        'message': 'Payload verified',
        'statusCode': 200,
      };

      final model = TransactionModel.fromJson(rawMap);

      expect(model.status, 'SUCCESS');
      expect(model.transactionId, 'TXN_123456');
      expect(model.statusCode, 200);
    });

    test('toJson should serialize TransactionModel to expected Map structure', () {
      const model = TransactionModel(
        status: 'SUCCESS',
        transactionId: 'TXN_999',
        message: 'Completed',
        statusCode: 200,
      );

      final map = model.toJson();

      expect(map['status'], 'SUCCESS');
      expect(map['txId'], 'TXN_999');
      expect(map['statusCode'], 200);
    });
  });
}