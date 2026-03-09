import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/days.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/exercise.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/exercise_model.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/weeks_cat.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/weeks_model.dart';
import 'package:gyms/core/utils/functions/setup_service_locator.dart';

import '../../../../../../core/utils/network/api/network_api.dart';
import '../../../../../../core/utils/network/network_request.dart';
import '../../../../../../core/utils/network/network_utils.dart';
import '../../models/my_messages_model/days_model.dart';

typedef AllDaysResponse = Either<String, AllDaysList>;
typedef AllWeeksResponse = Either<String, AllWeeksList>;

typedef AllExercisesResponse = Either<String, AllExercisesList>;

abstract class AllExercisesRemoteDataSource {
  Future<AllWeeksResponse> fetchAllWeeks(String userId);
  Future<AllDaysResponse> fetchAllDays(String catId, String userId);
  
  Future<AllExercisesResponse> fetchAllExercises(String numId, String weekId, String userId);
}

class AllExercisesRemoteDataSourceImpl extends AllExercisesRemoteDataSource {
  @override
  Future<AllDaysResponse> fetchAllDays(String catId, String userId) async {
    AllDaysResponse allDaysResponse = left("");
    var body = {"week_number": catId, "mem_id": userId};
    await getIt<NetworkRequest>().requestFutureData<DaysModel>(
      Method.post,
      params: body,
      options: Options(contentType: Headers.formUrlEncodedContentType),
      url: NewApi.doServerGetExercisesList,
      newBaseUrl: NewApi.baseUrl,
      onSuccess: (data) {
        if (data.status == 200 && data.data != null) {
          allDaysResponse = right(data.data!);
        } else if (data.status == 200 && data.data == null) {
          allDaysResponse = left(data.message!);
        } else {
          allDaysResponse = left(data.message!);
        }
      },
      onError: (code, msg) {
        allDaysResponse = left(code.toString());
      },
    );
    return allDaysResponse;
  }

  @override
  Future<AllWeeksResponse> fetchAllWeeks(String userId) async {
    AllWeeksResponse allWeeksResponse = left("");
    var body = {"mem_id": userId};
    await getIt<NetworkRequest>().requestFutureData<WeeksModel>(
      Method.post,
      params: body,
      options: Options(contentType: Headers.formUrlEncodedContentType),
      url: NewApi.doServerExercisesCat,
      newBaseUrl: NewApi.baseUrl,
      onSuccess: (data) {
        if (data.status == 200 && data.data != null) {
          allWeeksResponse = right(data.data!);
        } else if (data.status == 200 && data.data == null) {
          allWeeksResponse = left(data.message!);
        } else {
          allWeeksResponse = left(data.message!);
        }
      },
      onError: (code, msg) {
        allWeeksResponse = left(code.toString());
      },
    );
    return allWeeksResponse;
  }


 
 @override
  Future<AllExercisesResponse> fetchAllExercises(String numId, String weekId, String userId) async {
    AllExercisesResponse allExercisesResponse = left("");
    var body = {"week_number": weekId, "day_number": numId, "mem_id": userId};
    await getIt<NetworkRequest>().requestFutureData<ExerciseModel>(
      Method.post,
      params: body,
      options: Options(contentType: Headers.formUrlEncodedContentType),
      url: NewApi.doServerGetExercises,
      newBaseUrl: NewApi.baseUrl,
      onSuccess: (data) {
        if (data.status == 200 && data.data != null) {
          allExercisesResponse = right(data.data!);
        } else if (data.status == 200 && data.data == null) {
          allExercisesResponse = left(data.message!);
        } else {
          allExercisesResponse = left(data.message!);
        }
      },
      onError: (code, msg) {
        allExercisesResponse = left(code.toString());
      },
    );
    return allExercisesResponse;
  }
}
