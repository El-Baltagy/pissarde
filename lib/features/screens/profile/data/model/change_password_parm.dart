class ChangePasswordParm {
  final String  currentPassword, newPassword;
  ChangePasswordParm({required this.currentPassword, required this.newPassword});
  Map  <String, dynamic> toJson() => {
    'current_password': currentPassword,
     'password': newPassword,
     'password_confirmation': newPassword,

  };
}