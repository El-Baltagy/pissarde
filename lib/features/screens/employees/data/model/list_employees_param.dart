/// Parameter object for listing employees, carrying an optional page number
/// used for pagination (mirrors the market_prices SubCatogeriesInput pattern).
class EmployeesListParam {
  EmployeesListParam({this.page, this.name});

  final int? page;
  final String? name;

  Map<String, dynamic> toJsonParameters() => {
        if (page != null) 'page': page! + 1,
        // 'per_page': '10',
      };

  Map<String, dynamic>? toHeaders() {
    final trimmed = name?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return {'name': trimmed};
  }
}
