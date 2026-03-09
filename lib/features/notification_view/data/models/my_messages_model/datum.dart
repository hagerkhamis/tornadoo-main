import 'package:gyms/features/notification_view/domain/entities/message_entity.dart';

typedef AllMessagesList = List<MessageEntity>?;

class Datum extends MessageEntity {
  const Datum({
    super.title,
    super.daysRemaining,
    super.endDate,
    super.message,
    super.status,
    super.subscriptionId,
    //required.
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        title: json['title'],
        daysRemaining: json['days_remaining'],
        endDate: json['end_date'],
        message: json['message'],
        status: json['status'],
        subscriptionId: json['subscription_id'],
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'days_remaining': daysRemaining,
        'end_date': endDate,
        'message': message,
        'status': status,
        'subscription_id': subscriptionId,
      };
}
