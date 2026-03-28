class UserProfile {
  String fullName;
  String email;
  String? fileName;
  bool isConfirmed;

  UserProfile({
    this.fullName = '',
    this.email = '',
    this.fileName,
    this.isConfirmed = false,
  });
}