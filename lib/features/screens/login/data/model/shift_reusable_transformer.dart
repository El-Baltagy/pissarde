
dynamic transformShiftSchedules(dynamic data) {
  if (data is List) {
    return data.map(transformShiftSchedules).toList();
  }

  if (data is Map) {
    final result = <String, dynamic>{};

    data.forEach((key, value) {
      if (key == 'shift' && value is Map) {
        final shift = Map<String, dynamic>.from(value);

        final schedule = shift['weekly_schedule'];

        if (schedule is Map) {
          shift['weekly_schedule'] = schedule.entries.map((entry) {
            final item = Map<String, dynamic>.from(entry.value);

            return {
              'id': int.parse(entry.key.toString()),
              'start_time': item['start_time'],
              'end_time': item['end_time'],
            };
          }).toList();
        }

        result[key] = transformShiftSchedules(shift);
      } else {
        result[key] = transformShiftSchedules(value);
      }
    });

    return result;
  }

  return data;
}
