class CreateAttendanceCorrectionReqParam {
  final String date;
  final String? requested_check_in_at;
  final String? requested_check_out_at;
  final String reason;

  const CreateAttendanceCorrectionReqParam({
    required this.date,
    this.requested_check_in_at,
    this.requested_check_out_at,
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
        'date': date,
        if (requested_check_in_at != null)
          'requested_check_in_at': requested_check_in_at,
        if (requested_check_out_at != null)
          'requested_check_out_at': requested_check_out_at,
        'reason': reason,
      };
}
