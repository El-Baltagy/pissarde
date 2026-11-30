// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_shifts_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetAllShiftsResImpl _$$GetAllShiftsResImplFromJson(
        Map<String, dynamic> json) =>
    _$GetAllShiftsResImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => Shift.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetAllShiftsResImplToJson(
        _$GetAllShiftsResImpl instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
    };
