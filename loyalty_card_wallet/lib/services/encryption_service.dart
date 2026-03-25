import 'package:encrypt/encrypt.dart';

class EncryptionService {
  // Use a fixed key for simplicity in this prototype.
  // In a real app, you would securely store this key (e.g., flutter_secure_storage).
  static final _key = Key.fromUtf8('my32lengthsupersecretnooneknows1');
  static final _iv = IV.fromLength(16);
  static final _encrypter = Encrypter(AES(_key));

  /// Encrypts the card number
  static String encrypt(String plainText) {
    if (plainText.isEmpty) return '';
    final encrypted = _encrypter.encrypt(plainText, iv: _iv);
    return encrypted.base64;
  }

  /// Decrypts the card number
  static String decrypt(String encryptedText) {
    if (encryptedText.isEmpty) return '';
    try {
      final decrypted = _encrypter.decrypt64(encryptedText, iv: _iv);
      return decrypted;
    } catch (e) {
      return ''; // Return empty string if decryption fails
    }
  }
}
