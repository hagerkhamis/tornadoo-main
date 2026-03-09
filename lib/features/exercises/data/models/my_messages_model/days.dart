import '../../../domain/entities/days_entity.dart';

typedef AllDaysList = List<DaysEntity>?;

class Days extends DaysEntity {
  const Days({
    super.dayNum,
    super.weekNumber,
    super.excCount,
    super.title,
  });

  factory Days.fromJson(Map<String, dynamic> json) => Days(
        dayNum: json["day_number"],
        excCount: json["exercises_count"],
        weekNumber: json["week_number"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "day_number": dayNum,
        "exercises_count": excCount,
        "week_number": weekNumber,
        "title": title,
      };
}
