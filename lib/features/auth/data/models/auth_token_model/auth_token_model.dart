import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/auth_token/auth_token.dart';

part 'auth_token_model.freezed.dart';
part 'auth_token_model.g.dart';

@freezed
abstract class AuthTokenModel with _$AuthTokenModel {
  const factory AuthTokenModel({
    required String accessToken,
    required String idToken,
    required String tokenType,
    required int expiresIn,
  }) = _AuthTokenModel;

  factory AuthTokenModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokenModelFromJson(json);
}

extension AuthTokenModelMapper on AuthTokenModel {
  AuthToken toEntity() => AuthToken(
    accessToken: accessToken,
    idToken: idToken,
    tokenType: tokenType,
    expiresIn: expiresIn,
  );
}
