import 'package:flutter/material.dart';
import 'package:gyms/features/exercises/domain/entities/exercises_entity.dart';
import 'package:video_player/video_player.dart';

class ExerciseDetailCard extends StatelessWidget {
  final ExercisesEntity exercise;

  const ExerciseDetailCard({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    List<String> reps = List<String>.from(exercise.repetitions!);
    List<String> rests = List<String>.from(exercise.restPeriod!);
    List<String> weights = List<String>.from(exercise.weight!);
    List<String> devices = List<String>.from(exercise.deviceNumber!);

    return Card(
      color: const Color(0xFF1C1C1C),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          textDirection: TextDirection.rtl,
          children: [
            /// عنوان التمرين
            Text(
              exercise.exerciseName ?? "",
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.amber,
                  fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            /// وصف التمرين
            Text(
              exercise.exerciseDescription ?? "",
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const Divider(height: 20, color: Colors.white30),

            /// جدول الجولات
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: exercise.rounds,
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

            /// فيديو التمرين
            if (exercise.videos != null &&
                exercise.videos!.isNotEmpty &&
                exercise.videos![0].googleDriveDirect != null)
              _VideoPreviewWidget(
                  videoUrl: exercise.videos![0].googleDriveDirect!),

            const SizedBox(height: 12),

            /// التاريخ
            Text(
              "تاريخ التمرين: ${exercise.createdAt}",
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoBox(String label, String value) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.white54)),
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
}

class _VideoPreviewWidget extends StatefulWidget {
  final String videoUrl;
  const _VideoPreviewWidget({required this.videoUrl});

  @override
  State<_VideoPreviewWidget> createState() => _VideoPreviewWidgetState();
}

class _VideoPreviewWidgetState extends State<_VideoPreviewWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: _controller.value.isInitialized
          ? _controller.value.aspectRatio
          : 16 / 9,
      child: _controller.value.isInitialized
          ? Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(_controller),
                IconButton(
                  icon: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    color: Colors.amber,
                    size: 48,
                  ),
                  onPressed: () {
                    setState(() {
                      _controller.value.isPlaying
                          ? _controller.pause()
                          : _controller.play();
                    });
                  },
                )
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
