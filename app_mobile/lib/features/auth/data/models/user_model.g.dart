// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  username: json['username'] as String,
  email: json['email'] as String,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  isActive: json['isActive'] as bool? ?? true,
  isVerified: json['isVerified'] as bool? ?? false,
  echoEnabled: json['echoEnabled'] as bool? ?? false,
  echoPlan: json['echoPlan'] as String? ?? 'free',
  echoConfig: json['echoConfig'] as Map<String, dynamic>?,
  avatarUrl: json['avatarUrl'] as String?,
  role: json['role'] as String? ?? 'user',
  termsAccepted: json['termsAccepted'] as bool? ?? true,
  termsVersionCurrent: json['termsVersionCurrent'] as String?,
  karmaPoints: (json['karmaPoints'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'isActive': instance.isActive,
      'isVerified': instance.isVerified,
      'echoEnabled': instance.echoEnabled,
      'echoPlan': instance.echoPlan,
      'echoConfig': instance.echoConfig,
      'avatarUrl': instance.avatarUrl,
      'role': instance.role,
      'termsAccepted': instance.termsAccepted,
      'termsVersionCurrent': instance.termsVersionCurrent,
      'karmaPoints': instance.karmaPoints,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
