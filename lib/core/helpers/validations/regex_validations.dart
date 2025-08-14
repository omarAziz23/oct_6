class RegexValidations {
  /// Regular expression based email validation.
  static bool isEmailValid(String email) {
    return RegExp(r'^.+@[a-zA-Z]+\.[a-zA-Z]+(\.[a-zA-Z]+)*\s*$').hasMatch(email);
  }
  /// Regular expression based password validation.
  /// This regex requires at least one lowercase letter, one uppercase letter,
  /// one digit, one special character, and a minimum of 8 characters.
  static bool isPasswordValid(String password) {
    return RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$').hasMatch(password);
  }
  static bool isPhoneNumberValid(String phoneNumber) {
    return RegExp(r'^(010|011|012|015)[0-9]{8}$').hasMatch(phoneNumber);
  }
}