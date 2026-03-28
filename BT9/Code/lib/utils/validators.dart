class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return "Vui lòng nhập số điện thoại";
    }
    if (value.length < 10) {
      return "Số điện thoại phải có ít nhất 10 chữ số.";
    }
    return null;
  }
}