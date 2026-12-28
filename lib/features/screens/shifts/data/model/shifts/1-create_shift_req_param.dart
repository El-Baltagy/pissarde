
class WeeklyScheduleDayParam {
  final String start_time;
  final String end_time;

  const WeeklyScheduleDayParam({
    required this.start_time,
    required this.end_time,
  });

  Map<String, dynamic> toJson() => {
        'start_time': start_time,
        'end_time': end_time,
      };
}

class AddEditShiftReqParam {
  final int? id;
  final String name;
  final bool extends_next_day;
  final String grace_period_minutes;
  final String checkin_window_start_minutes;
  final String checkin_window_end_minutes;
  final String break_duration_minutes;
  final Map<String, WeeklyScheduleDayParam> weekly_schedule;

  const AddEditShiftReqParam({
    this.id,
    required this.name,
    this.extends_next_day = false,
    required this.grace_period_minutes,
    required this.checkin_window_start_minutes,
    required this.checkin_window_end_minutes,
    required this.break_duration_minutes,
    required this.weekly_schedule,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'extends_next_day': extends_next_day,
        'grace_period_minutes': grace_period_minutes,
        'checkin_window_start_minutes': checkin_window_start_minutes,
        'checkin_window_end_minutes': checkin_window_end_minutes,
        'break_duration_minutes': break_duration_minutes,
        'weekly_schedule': weekly_schedule.map(
          (key, value) => MapEntry(key, value.toJson()),
        ),
      };
}
