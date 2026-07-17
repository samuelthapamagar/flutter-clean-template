class LoginParam {
  final String password;
  final String email;

  const LoginParam({required this.password, required this.email});

  LoginParam copyWith({
    String? accountNumber,
    String? password,
    String? phone,
  }) {
    return LoginParam(
      password: password ?? this.password,
      email: phone ?? this.email,
    );
  }
}
