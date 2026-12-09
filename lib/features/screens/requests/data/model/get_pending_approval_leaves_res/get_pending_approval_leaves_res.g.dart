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
      total_days: (json['total_days'] as num).toInt(),
      reason: json['reason'] as String,
      emergency_phone: json['emergency_phone'] as String?,
      attachment_path: json['attachment_path'],
      status: json['status'] as String,
      target_reviewer_role: json['target_reviewer_role'] as String,
      target_reviewer_id: json['target_reviewer_id'],
      reviewed_by_id: json['reviewed_by_id'],
      reviewed_at: json['reviewed_at'],
      review_notes: json['review_notes'],
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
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
      'total_days': instance.total_days,
      'reason': instance.reason,
      'emergency_phone': instance.emergency_phone,
      'attachment_path': instance.attachment_path,
      'status': instance.status,
      'target_reviewer_role': instance.target_reviewer_role,
      'target_reviewer_id': instance.target_reviewer_id,
      'reviewed_by_id': instance.reviewed_by_id,
      'reviewed_at': instance.reviewed_at,
      'review_notes': instance.review_notes,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'user': instance.user.toJson(),
      'leave_type': instance.leave_type.toJson(),
    };
