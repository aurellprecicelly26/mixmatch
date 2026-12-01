/// Utilitas validasi form input MixMatch.
abstract final class Validators {
  static String? requiredField(String? value, {String fieldName = 'Kolom'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName wajib diisi';
    }
    return null;
  }
}
