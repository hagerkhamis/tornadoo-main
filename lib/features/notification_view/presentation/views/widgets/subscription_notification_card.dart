import 'package:flutter/material.dart';

class SubscriptionNotificationCard extends StatelessWidget {
  final String title;
  final String status;
  final int daysRemaining;
  final String endDate;
  final String message;

  const SubscriptionNotificationCard({
    super.key,
    required this.title,
    required this.status,
    required this.daysRemaining,
    required this.endDate,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    bool isExpired = status == 'expired';
    Color statusColor = isExpired ? Colors.red : Colors.green;

    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          textDirection: TextDirection.rtl,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الاشتراك: $title",
                  style: const TextStyle(
                      fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    isExpired ? 'منتهي' : 'ساري',
                    style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: const TextStyle(color: Colors.amber, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.date_range, size: 18, color: Colors.white70),
                const SizedBox(width: 6),
                Text(
                  "تاريخ الانتهاء: $endDate",
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.timelapse, size: 18, color: Colors.white70),
                const SizedBox(width: 6),
                Text(
                  "الأيام المتبقية: $daysRemaining",
                  style: TextStyle(
                    color: daysRemaining < 0 ? Colors.red : Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
