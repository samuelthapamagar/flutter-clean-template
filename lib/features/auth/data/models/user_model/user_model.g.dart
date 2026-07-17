// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  fullName: json['full_name'] as String,
  clientId: (json['client_id'] as num).toInt(),
  mobile: json['mobile'] as String,
  email: json['email'] as String?,
  address: json['address'] as String,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'client_id': instance.clientId,
      'mobile': instance.mobile,
      'email': instance.email,
      'address': instance.address,
    };
