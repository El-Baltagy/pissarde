
dynamic transformShiftSchedules(dynamic data) {
  if (data is List) {
    return data.map(transformShiftSchedules).toList();
  }

  if (data is Map) {
    final result = <String, dynamic>{};

    data.forEach((key, value) {
      if (key == 'weekly_schedule' && value is Map) {
        result[key] = value.entries.map((entry) {
          final item = Map<String, dynamic>.from(entry.value as Map);

          return {
            'id': int.tryParse(entry.key.toString())??0,
            'start_time': item['start_time'],
            'end_time': item['end_time'],
          };
        }).toList();
      } else {
        result[key] = transformShiftSchedules(value);
      }
    });

    return result;
  }

  return data;
}
