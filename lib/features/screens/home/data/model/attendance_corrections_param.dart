class AttendanceCorrectionsParam {
  AttendanceCorrectionsParam({this.page, this.type});

  final int? page;
  final String? type;

  Map<String, dynamic> toJsonParameters() => {
        if (page != null) 'page': page! + 1,
        if (type != null) 'type': type,
      };
}
