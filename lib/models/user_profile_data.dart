// Учебные данные пользователя: только в оперативной памяти, без сервера.
class UserProfileData {
  String fullName;
  String email;
  String password;

  UserProfileData({
    required this.fullName,
    required this.email,
    required this.password,
  });
}
