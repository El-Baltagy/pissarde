class ReviewAttendanceCorrectionReqParam {
  const ReviewAttendanceCorrectionReqParam({
    required this.id,
    required this.status,
    this.reviewNotes,
  });

  final int id;
  final String status;
  final String? reviewNotes;

  Map<String, dynamic> toJson() => {
        'status': status,
        if (reviewNotes != null && reviewNotes!.isNotEmpty)
          'review_notes': reviewNotes,
      };
}
