import 'package:flutter/material.dart';
import 'package:gyms/core/utils/gaps.dart';

import '../../../data/models/my_messages_model/my_subscribtions.dart';

class MySubscribtionsListItem extends StatelessWidget {
  const MySubscribtionsListItem({
    super.key,
    required this.ta3amemList,
    required this.itemIndex,
  });
  final AllSubscribtionsList ta3amemList;
  final int itemIndex;
  @override
  Widget build(BuildContext context) {
    return Container(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ta3amemList![itemIndex].subsName ?? "",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(Icons.timer, size: 16, color: Colors.black),
                      const SizedBox(width: 4),
                      Text(
                        ta3amemList![itemIndex].fromDateAr.toString(),
                        style: const TextStyle(color: Colors.black),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.timer, size: 16, color: Colors.black),
                      const SizedBox(width: 4),
                      Text(
                        ta3amemList![itemIndex].toDateAr.toString(),
                        style: const TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                  Gaps.vGap12,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(Icons.attach_money,
                          size: 16, color: Colors.black),
                      const SizedBox(width: 4),
                      Text(
                        "${ta3amemList![itemIndex].price.toString()} شيكل",
                        style: const TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
            child: Image.asset(
              'assets/images/list1.png', // Replace with your image path
              width: 140,
              height: 140,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
