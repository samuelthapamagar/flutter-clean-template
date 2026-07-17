import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/user/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'client_id') required int clientId,
    required String mobile,
    String? email,
    required String address,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelMapper on UserModel {
  User toEntity() => User(
    id: id,
    fullName: fullName,
    clientId: clientId,
    mobile: mobile,
    email: email,
    address: address,
  );
}
