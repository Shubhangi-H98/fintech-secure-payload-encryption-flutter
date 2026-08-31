import 'package:encrypt/encrypt.dart' as enc;

class EncryptionService {
  // Exact 32 characters = 256 bits for AES-256
  static final _key = enc.Key.fromUtf8('12345678901234567890123456789012'); //32-byte Key

  // Exact 16 characters = 128 bits IV for CBC mode
  static final _iv = enc.IV.fromUtf8('1234567890123456'); //16-byte IV

  static final _encrypter = enc.Encrypter(enc.AES(_key, mode: enc.AESMode.cbc)); // Run AES engine in CBC mode

  static String encryptPayload(String plainText) {
    if (plainText.isEmpty) return '';
    final encrypted = _encrypter.encrypt(plainText, iv: _iv);
    return encrypted.base64; // Converted Raw encrypted bytes into Base64 string
  }

  static String decryptPayload(String cipherTextBase64) {
    if (cipherTextBase64.isEmpty) return '';
    final decrypted = _encrypter.decrypt64(cipherTextBase64, iv: _iv);
    return decrypted;
  }
}