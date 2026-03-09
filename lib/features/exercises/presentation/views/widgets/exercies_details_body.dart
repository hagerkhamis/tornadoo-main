import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gyms/core/utils/constants.dart';
import 'package:gyms/core/utils/gaps.dart';
import 'package:gyms/features/exercises/domain/entities/exercises_entity.dart';
import 'package:gyms/features/exercises/presentation/views/widgets/editable_exercise_table.dart';

class ExerciesDetailsBody extends StatelessWidget {
  final ExercisesEntity exercisesEntity;

  const ExerciesDetailsBody({super.key, required this.exercisesEntity});

  @override
  Widget build(BuildContext context) {
    List<String> reps = List<String>.from(exercisesEntity.repetitions!);
    List<String> rests = List<String>.from(exercisesEntity.restPeriod!);
    List<String> weights = List<String>.from(exercisesEntity.weight!);
    List<String> devices = List<String>.from(exercisesEntity.deviceNumber!);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Video with overlay
          Gaps.vGap10,
          CarouselSlider(
            items: exercisesEntity.videos!.map((video) {
              return Builder(
                builder: (BuildContext context) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, KDriveVideoPlayerRoute,
                          arguments: video.googleDriveDirect);
                    },
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                          child: Image.asset(
                            'assets/images/list3.png', // Replace with your image path
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                              color: Color(0xff19191A),
                              borderRadius: BorderRadius.only()),
                          child: Text("vedio ${video.id}",
                              style: const TextStyle(color: Colors.white)),
                        ),
                        const Positioned.fill(
                          child: Center(
                            child: CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.amber,
                              child: Icon(Icons.play_arrow,
                                  size: 32, color: Colors.white),
                            ),
                          ),
                        ),
                        // const Positioned(
                        //   bottom: 8,
                        //   left: 16,
                        //   child: Row(
                        //     children: [
                        //       Icon(Icons.arrow_back_ios, color: Colors.white),
                        //       SizedBox(width: 8),
                        //       Icon(Icons.arrow_forward_ios, color: Colors.white),
                        //     ],
                        //   ),
                        // )
                      ],
                    ),
                  );
                },
              );
            }).toList(),
            options: CarouselOptions(
              // Decrease the viewport fraction to show part of the next and previous slides
              viewportFraction: 0.84,
              autoPlay: true,
              height: 130.h,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              enlargeCenterPage: true, // This will enlarge the current slide
              onPageChanged: (val, _) {
                //  index = val;
              },
            ),
          ),

          // Title & Description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Text(
                //   exercisesEntity.exerciseName ?? "",
                //   style: const TextStyle(
                //     color: Colors.white,
                //     fontSize: 18,
                //     fontWeight: FontWeight.bold,
                //   ),
                //   textDirection: TextDirection.rtl,
                // ),
                // const SizedBox(height: 8),
                // Text(
                //   exercisesEntity.exerciseDescription ?? "",
                //   style: const TextStyle(color: Colors.white70, fontSize: 14),
                //   textDirection: TextDirection.rtl,
                // ),
                // const SizedBox(height: 12),

                // // Details Row
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text('الجولات  -----> ${exercisesEntity.rounds}',
                //         style: const TextStyle(color: Colors.white)),
                //     Text(
                //         'التكرار     ----->  ${exercisesEntity.repetitions!.join('/')}',
                //         style: const TextStyle(color: Colors.white)),
                //     Text(
                //         'الراحة     ----->  ${exercisesEntity.restPeriod!.join('/')}',
                //         style: const TextStyle(color: Colors.white)),
                //     Text(
                //         'الوزن     ----->  ${exercisesEntity.weight!.join('/')}',
                //         style: const TextStyle(color: Colors.white)),
                //     Text(
                //         'الجهاز    ----->  ${exercisesEntity.deviceNumber!.join('/')}',
                //         style: const TextStyle(color: Colors.white)),
                //   ],
                // ),
                Text(
                  "تاريخ التمرين: ${exercisesEntity.createdAt}",
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                Gaps.vGap10,
                Text(
                  exercisesEntity.exerciseName ?? "",
                  style: const TextStyle(
                      fontSize: 18,
                      color: Colors.amber,
                      fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 6),

                /// وصف التمرين
                Text(
                  exercisesEntity.exerciseDescription ?? "",
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),

                const Divider(height: 20, color: Colors.white30),

                /// جدول الجولات
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: exercisesEntity.rounds,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        textDirection: TextDirection.rtl,
                        children: [
                          _infoBox("الجولة", "${index + 1}"),
                          _infoBox("تكرار", reps[index]),
                          _infoBox("وزن", weights[index]),
                          _infoBox("راحة", rests[index]),
                          _infoBox("جهاز", devices[index]),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
          Gaps.vGap10,
          Gaps.vGap10,
          const Text(
            "اضافة تمريناتي  ",
            style: TextStyle(
                fontSize: 18, color: Colors.amber, fontWeight: FontWeight.bold),
          ),
          Gaps.vGap10,

          // Table header
          EditableExerciseTable(
            exerciseId: exercisesEntity.id!,
          ),
          Gaps.vGap20,
        ],
      ),
    );
  }
}

Widget _infoBox(String label, String value) {
  return Column(
    children: [
      Text(label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
      const SizedBox(height: 4),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 13),
        ),
      ),
    ],
  );
}
