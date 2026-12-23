/// Form validators. Each returns an error message, or `null` when valid.
abstract final class Validators {
  static final _email = RegExp(r'^[\w\-.+]+@([\w-]+\.)+[\w-]{2,}$');
  static final _phone = RegExp(r'^\d{10}$');

  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email is required.';
    return _email.hasMatch(value) ? null : 'Invalid email address.';
  }

  /// Strength rules for choosing a new password.
  static String? newPassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required.';
    if (value.length < 6) return 'Password must be at least 6 characters long.';
    if (!value.contains(RegExp('[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!value.contains(RegExp('[0-9]'))) {
      return 'Password must contain at least one number.';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }
    return null;
  }

  static String? required(String? value, String field) =>
      value == null || value.isEmpty ? '$field is required.' : null;

  static String? phoneNumber(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required.';
    return _phone.hasMatch(value)
        ? null
        : 'Invalid phone number format (10 digits required).';
  }
}
