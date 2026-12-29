import 'package:dio/dio.dart';

class CreateLeaveRequestReqParam {
  final String leave_type_id;
  final String start_date;
  final String? end_date;
  // final bool? is_hourly;
  final int? hours;
  final String reason;
  final String emergency_phone;
  final String? attachmentPath;

  const CreateLeaveRequestReqParam({
    required this.leave_type_id,
    required this.start_date,
    this.end_date,
    // this.is_hourly,
    this.hours,
    required this.reason,
    required this.emergency_phone,
    this.attachmentPath,
  });

  Map<String, dynamic> toJson() => {
    'leave_type_id': leave_type_id,
    'start_date': start_date,

    if (end_date?.isNotEmpty == true) 'end_date': end_date,
    if (hours != null) 'is_hourly': true,
    if (hours != null) 'hours': hours,
    'reason': reason,
    'emergency_phone': emergency_phone,
  };

  Future<FormData> toFormData() async {
    final map = toJson();
    if (attachmentPath != null && attachmentPath!.isNotEmpty) {
      final fileName = attachmentPath!.split(RegExp(r'[/\\]')).last;
      map['attachment'] = await MultipartFile.fromFile(
        attachmentPath!,
        filename: fileName,
      );
    }
    return FormData.fromMap(map);
  }
}
