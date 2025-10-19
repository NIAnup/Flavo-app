class Validation {
  static String? notEmpty(String? value, [String? message]) {
    if (value == null || value.isEmpty) {
      return message ?? 'This field cannot be empty';
    }
    return null;
  }

 
  static String? username(String? value, [String? message]) {
    final emptyResult = notEmpty(value, 'Please enter a username');
    if (emptyResult != null) {
      return emptyResult;
    }
    final regex = RegExp(r'^[a-zA-Z0-9_]{3,25}$');
    if (!regex.hasMatch(value!)) {
      return message ?? 'Invalid username (3-25 chars, a-z, 0-9, _)';
    }
    return null;
  }

  
  static String? email(String? value, [String? message]) {
    final emptyResult = notEmpty(value, 'Please enter an email address');
    if (emptyResult != null) {
      return emptyResult;
    }
    final regex = RegExp(
      r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    );
    if (!regex.hasMatch(value!)) {
      return message ?? 'Please enter a valid email address';
    }
    return null;
  }

  static String? phoneNumber(String? value, [String? message]) {
    final emptyResult = notEmpty(value, 'Please enter a phone number');
    if (emptyResult != null) {
      return emptyResult;
    }
    final regex = RegExp(r'^\d{10}$');
    if (!regex.hasMatch(value!)) {
      return message ?? 'Please enter a valid 10-digit phone number';
    }
    return null;
  }

  static String? age(String? value, [String? message]) {
    final emptyResult = notEmpty(value, 'Please enter an age');
    if (emptyResult != null) {
      return emptyResult;
    }
    final age = int.tryParse(value!);
    if (age == null || age < 1 || age > 120) {
      return message ?? 'Please enter a valid age (1-120)';
    }
    return null;
  }

  static String? password(String? value, [String? message]) {
    final emptyResult = notEmpty(value, 'Please enter a password');
    if (emptyResult != null) {
      return emptyResult;
    }
    if (value!.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    if (!value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }
    return null;
  }
  
 
  static String? date(String? value, [String? message]) {
    final emptyResult = notEmpty(value, 'Please enter a date');
    if (emptyResult != null) {
      return emptyResult;
    }

    final formatRegex = RegExp(r'^\d{2}/\d{2}/\d{4}$');
    if (!formatRegex.hasMatch(value!)) {
      return message ?? 'Please use the MM/DD/YYYY format';
    }

    try {
      final parts = value.split('/');
      final month = int.parse(parts[0]);
      final day = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      DateTime(year, month, day);

      return null; // Date is valid
    } catch (e) {
      return message ?? 'Please enter a valid date';
    }
  }

   static String? validateCountryCode(String value, String msg1, String msg2) {
    if (value.isEmpty) {
      return msg1;
    }
    if (value.isEmpty) {
      return msg2;
    }
    return null;
  }

  static String capitalize(String s) => s[0].toUpperCase() + s.substring(1);

}
