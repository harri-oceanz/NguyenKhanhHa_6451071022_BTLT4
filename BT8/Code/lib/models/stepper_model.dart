class MultiStepModel {
  String fullName = 'Nguyen Lan Huong';
  String email = 'lanhuong.nguyen@example.com';
  String phone = '(+84) 912 345 678';
  String currentAddress = '';

  // Dữ liệu địa chỉ 3 cấp
  String? city;
  String? district;
  String? ward;

  // Kiểm tra xem đã chọn đủ bộ địa chỉ chưa
  bool get isAddressComplete => city != null && district != null && ward != null;

  MultiStepModel();
}