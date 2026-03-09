import 'package:flutter/material.dart';
import 'package:gyms/features/exercises/domain/entities/days_entity.dart';
import 'package:gyms/core/utils/gaps.dart';

class DaysCard extends StatelessWidget {
  const DaysCard({super.key, required this.offersList});
  final DaysEntity offersList;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 2),
        borderRadius: BorderRadius.circular(16),
        color: Colors.transparent, // Or a dark background color
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        textDirection: TextDirection.rtl,
        children: [
          // Right: yellow icon
          Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Colors.amber,
                child:
                    Icon(Icons.directions_run, color: Colors.white, size: 30),
              ),
              Gaps.hGap30,
              Center(
                child: Text(
                  offersList.title ?? "",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          // Middle: label

          // Left: back arrow
          const Icon(Icons.arrow_right_outlined, color: Colors.white, size: 30),
        ],
      ),
    );
  }
}
