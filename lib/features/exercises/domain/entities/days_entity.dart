import 'package:equatable/equatable.dart';

class DaysEntity extends Equatable {
  final int? dayNum;
  final int? excCount;
  final int? weekNumber;
  final String? title;

  const DaysEntity({
    this.dayNum,
    this.excCount,
    this.weekNumber,
    this.title,
  });

  @override
  List<Object?> get props => [
        dayNum,
        excCount,
        weekNumber,
        title,
      ];
}
