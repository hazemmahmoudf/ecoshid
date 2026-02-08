class Validators {
  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your password";
    }
    if (value.trim().length < 8) {
      return "Password must be at least 8 characters";
    }

    if (!RegExp(r'.*\d.*').hasMatch(value.trim())) {
      return "Password must contain at least one number";
    }

    if (!RegExp(r'.*[A-Z].*').hasMatch(value.trim())) {
      return "Password must contain at least one uppercase letter";
    }

    return null;
  }

  static String? confirmPassWord(String? value, String password) {
    if (value == null || value.trim().isEmpty) {
      return "Please confirm your password";
    }

    if (value.trim() != password.trim()) {
      return "Passwords do not match";
    }

    return null;
  }

  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your name";
    }
    return null;
  }

  static String? phone(String? value) {
    final regex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
    if (value == null || value.trim().isEmpty) {
      return "Please enter your phone";
    }
    if (!regex.hasMatch(value.trim())) {
      return "Invalid phone";
    }
    return null;
  }

  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your address";
    }
    return null;
  }

  static String? personId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your ID";
    }
    if (!RegExp(r'^[0-9]{14}$').hasMatch(value.trim())) {
      return "ID must be 14 digits";
    }
    return null;
  }

  static String? email(String? value) {
    final regex = RegExp(r'^[\w\-_+]+@[A-Za-z]+\.[A-Za-z]{3}$');
    if (value == null || value.trim().isEmpty) {
      return "Please enter your email";
    }
    if (!regex.hasMatch(value.trim())) {
      return "The email you entered is invalid, please enter a valid email";
    }
    return null;
  }
}
