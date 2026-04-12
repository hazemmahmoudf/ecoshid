// ignore_for_file: curly_braces_in_flow_control_structures

class Validators {
  // ================= Helpers =================

  /// Remove ALL spaces (email, username, phone, password)
  static String _noSpaces(String? value) {
    return (value ?? '').replaceAll(RegExp(r'\s+'), '');
  }

  /// Trim + normalize multiple spaces to single (names, address)
  static String _normalizeSpaces(String? value) {
    return (value ?? '').trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  // ================= Password =================

  static String? loginPassword(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter your password";
    return null;
  }

  static String? password(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter your password";
    if (v.length < 8) return "Password too short";
    if (!RegExp(r'\d').hasMatch(v)) return "Include at least 1 number";
    if (!RegExp(r'[A-Z]').hasMatch(v))
      return "Include at least 1 uppercase letter";
    if (!RegExp(r'[a-z]').hasMatch(v))
      return "Include at least 1 lowercase letter";
    if (!RegExp(r'[^A-Za-z0-9]').hasMatch(v))
      return "Include at least 1 special character";
    if (v.length > 64) return "Password too long";
    return null;
  }

  static String? confirmPassWord(String? value, String password) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Confirm your password";
    if (v != _noSpaces(password)) return "Passwords do not match";
    return null;
  }

  // ================= Names =================
  static final _lettersOnlyRegex = RegExp(
    r'^[\p{L}\s]+$',
    unicode: true,
  ); // ⚡ يسمح بالمسافات

  static String? name(String? value) {
    final v = _normalizeSpaces(value); // ⚡ يسمح بالمسافات
    if (v.isEmpty) return "Enter first name";
    if (v.length < 2) return "First name too short";
    if (v.length > 50) return "First name too long";
    if (!_lettersOnlyRegex.hasMatch(v)) {
      return "First name must contain letters only";
    }
    return null;
  }

  // ================= Username =================
  static String? userName(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter username";
    if (v.length < 4) return "Username too short";
    if (v.length > 20) return "Username too long";
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9._]*$').hasMatch(v)) {
      return "Use letters, numbers, dots, underscores";
    }
    if (v.startsWith('.') ||
        v.startsWith('_') ||
        v.endsWith('.') ||
        v.endsWith('_')) {
      return "Cannot start or end with '.' or '_'";
    }
    if (v.contains('..') || v.contains('__')) {
      return "No consecutive dots or underscores";
    }
    return null;
  }

  // ================= Phone (Egypt) =================
  static String? phone(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter phone number";

    final localRegex = RegExp(r'^(010|011|012|015)\d{8}$');
    final e164Regex = RegExp(r'^\+?20(10|11|12|15)\d{8}$');

    if (!(localRegex.hasMatch(v) || e164Regex.hasMatch(v))) {
      return "Invalid phone number";
    }
    return null;
  }

  // ================= Address =================
  static String? address(String? value) {
    final v = _normalizeSpaces(value); // ⚡ يسمح بالمسافات
    if (v.isEmpty) return "Enter address";
    if (v.length < 5) return "Address too short";
    if (v.length > 200) return "Address too long";
    if (!RegExp(r"^[\p{L}\d\s,.\-/#]+$", unicode: true).hasMatch(v)) {
      return "Invalid characters in address";
    }
    return null;
  }

  // ================= Date of Birth =================
  static String? dateOfBirth(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter date of birth";

    final regex = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!regex.hasMatch(v)) return "Use format YYYY-MM-DD";

    try {
      final date = DateTime.parse(v);
      final now = DateTime.now();

      if (date.isAfter(now)) return "Date cannot be in the future";

      int age = now.year - date.year;
      final hadBirthday =
          now.month > date.month ||
          (now.month == date.month && now.day >= date.day);
      if (!hadBirthday) age--;

      if (age > 120) return "Invalid age";
    } catch (_) {
      return "Invalid date";
    }
    return null;
  }

  // ================= Email =================
  static String? email(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter email";

    final regex = RegExp(r"^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$");
    if (!regex.hasMatch(v)) return "Invalid email";
    return null;
  }

  static String? validateMaxMin(String? value, String otherValue, bool isMax) {
    if (value == null || value.isEmpty) return "Required";
    final current = double.tryParse(value);
    final other = double.tryParse(otherValue);

    if (current == null) return "Invalid number";
    if (other != null) {
      if (isMax && current <= other) return "Must be > Min";
      if (!isMax && current >= other) return "Must be < Max";
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter $fieldName";
    }
    return null;
  }

  static String? validateSelector(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "Please select $fieldName";
    }
    return null;
  }

  // ================= Category / Location / Badge Name =================
  static String? title(String? value) {
    final v = _normalizeSpaces(value);

    if (v.isEmpty) return "Enter name";

    if (v.length < 2) {
      return "Name too short";
    }

    if (v.length > 40) {
      return "Name too long";
    }

    final regex = RegExp(r'^[\p{L}\s]+$', unicode: true);

    if (!regex.hasMatch(v)) {
      return "Name must contain letters only";
    }

    return null;
  }

  // ================= Plan Validators =================

  /// Validate positive number (cost and limit)
  static String? positiveNumber(String? value, {String fieldName = 'Value'}) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Enter $fieldName";

    final number = double.tryParse(v);
    if (number == null) return "$fieldName must be a number";
    if (number <= 0) return "$fieldName must be greater than 0";

    return null;
  }

  /// Validate plan month selection
  /// Business rules:
  /// - Day must be 1-5 only (billing period start days)
  /// - Year: current year ✓, future years ✓, past years ✗
  /// - Month: if year=current, month ≥ current month; if year > current, all months allowed
  /// - Validation is separate from date picker constraints
  static String? planMonth(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "Select a plan month";

    final regex = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!regex.hasMatch(v)) return "Invalid date format";

    try {
      final selectedDate = DateTime.parse(v);
      final now = DateTime.now();

      // Rule 1: Day must be only 1-5 (billing period start days)
      if (selectedDate.day < 1 || selectedDate.day > 5) {
        return "Plan day must be between 1 and 5";
      }

      // Rule 2: Year cannot be in the past
      if (selectedDate.year < now.year) {
        return "Cannot set plan for past year";
      }

      // Rule 3: If year is current year, month must be >= current month
      if (selectedDate.year == now.year && selectedDate.month < now.month) {
        return "Cannot set plan for past month in current year";
      }

      return null;
    } catch (_) {
      return "Invalid date";
    }
  }
}
