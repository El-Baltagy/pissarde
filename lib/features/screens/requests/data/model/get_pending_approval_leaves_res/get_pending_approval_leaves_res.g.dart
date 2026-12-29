// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pending_approval_leaves_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetPendingApprovalLeavesResImpl _$$GetPendingApprovalLeavesResImplFromJson(
        Map<String, dynamic> json) =>
    _$GetPendingApprovalLeavesResImpl(
      current_page: (json['current_page'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              PendingApprovalLeavesItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      last_page: (json['last_page'] as num).toInt(),
    );

Map<String, dynamic> _$$GetPendingApprovalLeavesResImplToJson(
        _$GetPendingApprovalLeavesResImpl instance) =>
    <String, dynamic>{
      'current_page': instance.current_page,
      'data': instance.data.map((e) => e.toJson()).toList(),
      'last_page': instance.last_page,
    };

_$PendingApprovalLeavesItemImpl _$$PendingApprovalLeavesItemImplFromJson(
        Map<String, dynamic> json) =>
    _$PendingApprovalLeavesItemImpl(
      id: (json['id'] as num).toInt(),
      user_id: (json['user_id'] as num).toInt(),
      leave_type_id: (json['leave_type_id'] as num).toInt(),
      start_date: json['start_date'] as String,
      end_date: json['end_date'] as String,
      emergency_phone: json['emergency_phone'] as String?,
      total_days: (json['total_days'] as num).toDouble(),
      reason: json['reason'] as String,
      status: json['status'] as String,
      attachment_url: json['attachment_url'] as String?,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      leave_type:
          LeaveTypeItem.fromJson(json['leave_type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PendingApprovalLeavesItemImplToJson(
        _$PendingApprovalLeavesItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'leave_type_id': instance.leave_type_id,
      'start_date': instance.start_date,
      'end_date': instance.end_date,
      'emergency_phone': instance.emergency_phone,
      'total_days': instance.total_days,
      'reason': instance.reason,
      'status': instance.status,
      'attachment_url': instance.attachment_url,
      'user': instance.user.toJson(),
      'leave_type': instance.leave_type.toJson(),
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: (json['id'] as num).toInt(),
      employee_code: json['employee_code'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employee_code': instance.employee_code,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
    };
