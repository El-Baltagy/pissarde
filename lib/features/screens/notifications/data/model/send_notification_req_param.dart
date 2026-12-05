/// Request parameters for `POST /api/notifications/send`.
class SendNotificationReqParam {
  SendNotificationReqParam({
    required this.targetType,
    required this.title,
    required this.body,
    this.targetId,
  });

  /// Target scope: `all`, `branch`, `shift`, or `user`.
  final String targetType;

  /// Target entity ID (`branch_id`, `shift_id`, or `user_id`) when required.
  final int? targetId;

  final String title;
  final String body;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'target_type': targetType,
      'title': title,
      'body': body,
    };
    if (targetId != null) {
      switch (targetType) {
        case 'branch':
          map['branch_id'] = targetId;
        case 'shift':
          map['shift_id'] = targetId;
        case 'user':
          map['user_id'] = targetId;
      }
    }
    return map;
  }
}
