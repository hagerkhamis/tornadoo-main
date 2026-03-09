import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gyms/core/utils/constants.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/exercise.dart';

class ExercisesItem extends StatelessWidget {
  const ExercisesItem({
    super.key,
    required this.ta3amemList,
    required this.itemIndex,
  });
  final AllExercisesList ta3amemList;
  final int itemIndex;
  @override
  Widget build(BuildContext context) {
    //   boxCode = Hive.box<CodeEntity>(kCodeDataBox);
    return Container(
      width: double.infinity,
      height: 100,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                ta3amemList![itemIndex].exerciseName ?? "",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: CachedNetworkImage(
                errorWidget: (context, url, error) => Icon(
                  Icons.person,
                  color: kPrimaryColor,
                ),
                progressIndicatorBuilder: (context, url, progress) => Center(
                  child: CircularProgressIndicator(
                      value: progress.progress, color: kPrimaryColor),
                ),
                imageUrl: ta3amemList![itemIndex].imageUrl ?? "",
                height: 80,
                width: 80,
                fit: BoxFit.fill,
              )),

          // ClipRRect(

          //     child: NetworkImage(
          //       ta3amemList![itemIndex].imageUrl ?? "",
          //       width: 140,
          //       height: 140,
          //     )

          //     // Image.asset(
          //     //   'assets/images/list2.png', // Replace with your image path
          //     //   width: 140,
          //     //   height: 140,
          //     //   fit: BoxFit.cover,
          //     // ),
          //     ),
        ],
      ),
    );
  }
}
