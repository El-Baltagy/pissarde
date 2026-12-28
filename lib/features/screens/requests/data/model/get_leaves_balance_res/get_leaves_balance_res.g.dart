// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_leaves_balance_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetLeavesBalanceResImpl _$$GetLeavesBalanceResImplFromJson(
        Map<String, dynamic> json) =>
    _$GetLeavesBalanceResImpl(
      year: (json['year'] as num).toInt(),
      balances: (json['balances'] as List<dynamic>)
          .map((e) => BalanceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetLeavesBalanceResImplToJson(
        _$GetLeavesBalanceResImpl instance) =>
    <String, dynamic>{
      'year': instance.year,
      'balances': instance.balances.map((e) => e.toJson()).toList(),
    };

_$BalanceItemImpl _$$BalanceItemImplFromJson(Map<String, dynamic> json) =>
    _$BalanceItemImpl(
      id: (json['id'] as num).toInt(),
      user_id: (json['user_id'] as num).toInt(),
      leave_type_id: (json['leave_type_id'] as num).toInt(),
      year: (json['year'] as num).toInt(),
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
      leave_type:
          LeaveTypeItem.fromJson(json['leave_type'] as Map<String, dynamic>),
      allocated_breakdown: json['allocated_breakdown'] == null
          ? null
          : BreakDownItem.fromJson(
              json['allocated_breakdown'] as Map<String, dynamic>),
      used_breakdown: json['used_breakdown'] == null
          ? null
          : BreakDownItem.fromJson(
              json['used_breakdown'] as Map<String, dynamic>),
      pending_breakdown: json['pending_breakdown'] == null
          ? null
          : BreakDownItem.fromJson(
              json['pending_breakdown'] as Map<String, dynamic>),
      remaining_breakdown: json['remaining_breakdown'] == null
          ? null
          : BreakDownItem.fromJson(
              json['remaining_breakdown'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$BalanceItemImplToJson(_$BalanceItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'leave_type_id': instance.leave_type_id,
      'year': instance.year,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'leave_type': instance.leave_type.toJson(),
      'allocated_breakdown': instance.allocated_breakdown?.toJson(),
      'used_breakdown': instance.used_breakdown?.toJson(),
      'pending_breakdown': instance.pending_breakdown?.toJson(),
      'remaining_breakdown': instance.remaining_breakdown?.toJson(),
    };

_$BreakDownItemImpl _$$BreakDownItemImplFromJson(Map<String, dynamic> json) =>
    _$BreakDownItemImpl(
      days: (json['days'] as num).toInt(),
      hours: (json['hours'] as num).toInt(),
      total_hours: (json['total_hours'] as num).toInt(),
      label: json['label'] as String?,
    );

Map<String, dynamic> _$$BreakDownItemImplToJson(_$BreakDownItemImpl instance) =>
    <String, dynamic>{
      'days': instance.days,
      'hours': instance.hours,
      'total_hours': instance.total_hours,
      'label': instance.label,
    };
