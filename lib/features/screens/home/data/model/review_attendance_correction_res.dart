class ReviewAttendanceCorrectionRes {
  const ReviewAttendanceCorrectionRes({
    this.success = true,
    this.message = '',
  });

  final bool success;
  final String message;

  factory ReviewAttendanceCorrectionRes.fromJson(Map<String, dynamic> json) {
    return ReviewAttendanceCorrectionRes(
      success: json['success'] as bool? ?? true,
      message: json['message'] as String? ?? '',
    );
  }
}
