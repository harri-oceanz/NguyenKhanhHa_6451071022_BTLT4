class Validator {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Không được để trống";
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Không được để trống";
    }
    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
      return "Email không hợp lệ";
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Không được để trống";
    }
    if (value.length < 6) {
      return "Mật khẩu tối thiểu 6 ký tự";
    }
    return null;
  }
}