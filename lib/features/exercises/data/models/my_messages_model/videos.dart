import 'package:gyms/features/exercises/domain/entities/exercises_entity.dart';

class VideosModel extends VideosEntity {
  const VideosModel({
    super.id,
    super.googleDriveDirect,
  });

  factory VideosModel.fromJson(Map<String, dynamic> json) => VideosModel(
        id: json['id'],
        googleDriveDirect: json['google_drive_direct'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'google_drive_direct': googleDriveDirect,
      };
}
