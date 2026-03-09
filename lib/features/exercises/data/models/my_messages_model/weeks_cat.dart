import '../../../domain/entities/weeks_entity.dart';

typedef AllWeeksList = List<WeeksEntity>?;

class WeeksCat extends WeeksEntity {
  const WeeksCat({
    super.weekNum,
    super.title,
  });

  factory WeeksCat.fromJson(Map<String, dynamic> json) => WeeksCat(
        weekNum: json["week_number"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "week_number": weekNum,
        "title": title,
      };
}
