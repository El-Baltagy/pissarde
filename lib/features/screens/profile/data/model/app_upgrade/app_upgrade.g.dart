// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_upgrade.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppUpgradeImpl _$$AppUpgradeImplFromJson(Map<String, dynamic> json) =>
    _$AppUpgradeImpl(
      android_version: json['android_version'] as String,
      ios_version: json['ios_version'] as String,
      android_build: (json['android_build'] as num).toInt(),
      ios_build: (json['ios_build'] as num).toInt(),
      android_force_update: json['android_force_update'] as bool,
      ios_force_update: json['ios_force_update'] as bool,
      android_store_url: json['android_store_url'] as String?,
      ios_store_url: json['ios_store_url'] as String?,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$$AppUpgradeImplToJson(_$AppUpgradeImpl instance) =>
    <String, dynamic>{
      'android_version': instance.android_version,
      'ios_version': instance.ios_version,
      'android_build': instance.android_build,
      'ios_build': instance.ios_build,
      'android_force_update': instance.android_force_update,
      'ios_force_update': instance.ios_force_update,
      'android_store_url': instance.android_store_url,
      'ios_store_url': instance.ios_store_url,
      'updated_at': instance.updated_at,
    };
