// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SuccessImpl<T> _$$SuccessImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _$SuccessImpl<T>(
  fromJsonT(json['data']),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$SuccessImplToJson<T>(
  _$SuccessImpl<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'data': toJsonT(instance.data),
  'runtimeType': instance.$type,
};

_$FailureImpl<T> _$$FailureImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _$FailureImpl<T>(
  json['message'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$FailureImplToJson<T>(
  _$FailureImpl<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'message': instance.message,
  'runtimeType': instance.$type,
};

_$LoginResponseImpl _$$LoginResponseImplFromJson(Map<String, dynamic> json) =>
    _$LoginResponseImpl(
      token: json['token'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$$LoginResponseImplToJson(_$LoginResponseImpl instance) =>
    <String, dynamic>{'token': instance.token, 'message': instance.message};
