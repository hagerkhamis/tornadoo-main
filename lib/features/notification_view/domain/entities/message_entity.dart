import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final int? subscriptionId;
  final String? title;
  final String? status;
  final int? daysRemaining;
  final String? endDate;
  final String? message;

  const MessageEntity(
      {this.subscriptionId,
      this.title,
      this.status,
      this.daysRemaining,
      this.endDate,
      this.message});

  @override
  List<Object?> get props => [
        subscriptionId,
        title,
        status,
        daysRemaining,
        endDate,
        message
      ];
}
