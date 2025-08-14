class ChangePasswordRequest {
  final String currentPassword;
  final String newPassword;
  final String rePassword;

  ChangePasswordRequest({
    required this.currentPassword,
    required this.newPassword,
    required this.rePassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'currentPassword': currentPassword,
      'newPassword': newPassword,
      'rePassword': rePassword,
    };
  }
}
