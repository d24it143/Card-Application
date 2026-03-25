class Formatters {
  /// Masks the card number showing only the last 4 digits
  static String maskCardNumber(String number) {
    if (number.length <= 4) return number;
    final maskedLength = number.length - 4;
    final masked = List.filled(maskedLength, '•').join('');
    final lastFour = number.substring(maskedLength);
    // Add spaces for readability
    return _splitInChunks('$masked$lastFour', 4);
  }

  static String _splitInChunks(String value, int chunkSize) {
    var result = '';
    for (var i = 0; i < value.length; i += chunkSize) {
      if (i > 0) result += ' ';
      result += value.substring(i, i + chunkSize > value.length ? value.length : i + chunkSize);
    }
    return result;
  }
}
