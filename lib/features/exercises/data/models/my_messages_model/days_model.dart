import 'package:gyms/core/utils/functions/base_one_response.dart';

import 'days.dart';

class DaysModel extends BaseOneResponse {
  const DaysModel({
    super.status,
    super.data,
    super.message,
  });

  factory DaysModel.fromJson(Map<String, dynamic> json) {
    return DaysModel(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Days.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.map((e) => e.toJson()).toList(),
      };
}
