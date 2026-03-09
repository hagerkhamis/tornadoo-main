import 'package:equatable/equatable.dart';

class WeeksEntity extends Equatable {
  final dynamic weekNum;
  final dynamic title;

  const WeeksEntity({
    this.weekNum,
    this.title,
  });

  @override
  List<Object?> get props => [
        weekNum,
        title,
      ];
}
