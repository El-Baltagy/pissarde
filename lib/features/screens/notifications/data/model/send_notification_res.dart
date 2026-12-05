/// Response model for `POST /api/notifications/send`.
class SendNotificationRes {
  const SendNotificationRes({
    required this.success,
    this.message,
    this.recipientsCount,
    this.devicesCount,
  });

  final bool success;
  final String? message;
  final int? recipientsCount;
  final int? devicesCount;

  factory SendNotificationRes.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    return SendNotificationRes(
      success: json['success'] == true || json['status'] == true,
      message: json['message']?.toString(),
      recipientsCount: _toInt(
        data['recipients_count'] ?? data['recipientsCount'] ?? data['recipients'],
      ),
      devicesCount: _toInt(
        data['devices_count'] ??
            data['devicesCount'] ??
            data['target_devices_count'] ??
            data['devices'],
      ),
    );
  }

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
