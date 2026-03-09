import 'package:gyms/features/exercises/data/models/my_messages_model/weeks_cat.dart';
import 'package:gyms/core/utils/functions/base_one_response.dart';

class WeeksModel extends BaseOneResponse {
  const WeeksModel({
    super.status,
    super.data,
    super.message,
  });

  factory WeeksModel.fromJson(Map<String, dynamic> json) {
    return WeeksModel(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => WeeksCat.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.map((e) => e.toJson()).toList(),
      };
}
