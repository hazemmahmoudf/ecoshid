// ignore_for_file: curly_braces_in_flow_control_structures

class Validators {
  static String _noSpaces(String? value) => (value ?? '').replaceAll(RegExp(r'\s+'), '');
  static String _normalizeSpaces(String? value) => (value ?? '').trim().replaceAll(RegExp(r'\s+'), ' ');

  // ================= Password =================

  static String? loginPassword(String? value) {
    if (_noSpaces(value).isEmpty) return "• Password is required";
    return null;
  }

  static String? password(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "• Password is required";

    List<String> errors = [];
    if (v.length < 8) errors.add("• At least 8 characters");
    if (!RegExp(r'[A-Z]').hasMatch(v)) errors.add("• At least 1 uppercase letter (A-Z)");
    if (!RegExp(r'[a-z]').hasMatch(v)) errors.add("• At least 1 lowercase letter (a-z)");
    if (!RegExp(r'\d').hasMatch(v)) errors.add("• At least 1 number (0-9)");
    if (!RegExp(r'[^A-Za-z0-9]').hasMatch(v)) errors.add("• At least 1 special character (!@#\$)");

    if (errors.isNotEmpty) return errors.join('\n');
    if (v.length > 64) return "• Password is too long";
    return null;
  }

  static String? confirmPassWord(String? value, String password) {
    if (_noSpaces(value).isEmpty) return "• Confirm your password";
    if (_noSpaces(value) != _noSpaces(password)) return "• Passwords do not match";
    return null;
  }

  // ================= Names =================
  static String? name(String? value) {
    final v = _normalizeSpaces(value);
    if (v.isEmpty) return "• Full name is required";
    
    List<String> errors = [];
    if (v.length < 2) errors.add("• At least 2 letters");
    if (v.length > 50) errors.add("• Maximum 50 letters");
    if (!RegExp(r'^[\p{L}\s]+$', unicode: true).hasMatch(v)) {
      errors.add("• Letters and spaces only");
    }

    return errors.isNotEmpty ? errors.join('\n') : null;
  }

  // ================= Username =================
  static String? userName(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "• Username is required";

    List<String> errors = [];
    if (v.length < 4) errors.add("• At least 4 characters");
    if (v.length > 20) errors.add("• Maximum 20 characters");
    if (!RegExp(r'^[A-Za-z][A-Za-z0-9._]*$').hasMatch(v)) {
      errors.add("• Start with letter (use a-z, 0-9, . , _)");
    }
    if (v.startsWith('.') || v.startsWith('_') || v.endsWith('.') || v.endsWith('_')) {
      errors.add("• Cannot start or end with '.' or '_'");
    }

    return errors.isNotEmpty ? errors.join('\n') : null;
  }

  // ================= Phone =================
  static String? phone(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "• Phone number is required";
    final reg = RegExp(r'^(010|011|012|015)\d{8}$|^\+?20(10|11|12|15)\d{8}$');
    if (!reg.hasMatch(v)) return "• Enter a valid Egyptian phone number";
    return null;
  }

  // ================= Email =================
  static String? email(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "• Email is required";
    final reg = RegExp(r"^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$");
    if (!reg.hasMatch(v)) return "• Enter a valid email address";
    return null;
  }

  // ================= Date of Birth =================
  static String? dateOfBirth(String? value) {
    if (value == null || value.isEmpty) return "• Date of birth is required";
    return null;
  }

  // ================= Common Validators =================

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) return "• $fieldName is required";
    return null;
  }

  static String? validateSelector(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) return "• Please select $fieldName";
    return null;
  }

  static String? validateMaxMin(String? value, String otherValue, bool isMax) {
    if (value == null || value.isEmpty) return "• Required";
    final current = double.tryParse(value);
    final other = double.tryParse(otherValue);

    if (current == null) return "• Invalid number";
    if (other != null) {
      if (isMax && current <= other) return "• Must be > Min";
      if (!isMax && current >= other) return "• Must be < Max";
    }
    return null;
  }

  static String? positiveNumber(String? value, {String fieldName = 'Value'}) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "• Enter $fieldName";
    final number = double.tryParse(v);
    if (number == null) return "• $fieldName must be a number";
    if (number <= 0) return "• $fieldName must be > 0";
    return null;
  }

  // ================= Plan / Title =================

  static String? address(String? value) {
    final v = _normalizeSpaces(value);
    if (v.isEmpty) return "• Address is required";
    if (v.length < 5) return "• Address must be at least 5 characters";
    return null;
  }

  static String? title(String? value) {
    final v = _normalizeSpaces(value);
    if (v.isEmpty) return "• Name is required";
    List<String> errors = [];
    if (v.length < 2) errors.add("• At least 2 characters");
    if (!RegExp(r'^[\p{L}\s]+$', unicode: true).hasMatch(v)) errors.add("• Letters only");
    return errors.isNotEmpty ? errors.join('\n') : null;
  }

  static String? planMonth(String? value) {
    final v = _noSpaces(value);
    if (v.isEmpty) return "• Select a plan month";
    try {
      final selectedDate = DateTime.parse(v);
      final now = DateTime.now();
      
      if (selectedDate.day > 5) {
        return "• Please select a day between the 1st and 5th of the month.";
      }

      if (now.day > 5 && selectedDate.year == now.year && selectedDate.month == now.month) {
        return "• Cannot add a plan for the current month after day 5. Please select next month.";
      }

      if (selectedDate.year < now.year) return "• Cannot set for past year";
      if (selectedDate.year == now.year && selectedDate.month < now.month) return "• Cannot set for past month";

      return null;
    } catch (_) {
      return "• Invalid date";
    }
  }
}
