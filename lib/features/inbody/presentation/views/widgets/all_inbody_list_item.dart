import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gyms/core/utils/constants.dart';
import 'package:gyms/features/bottom_nav/presentation/manger/cubit/bottom_nav_cubit.dart';
import 'package:gyms/features/inbody/domain/entities/Inbody.dart';
import 'package:gyms/features/inbody/presentation/manager/delete_inbody_cubit/delete_inbody_cubit.dart';

class AllInbodyListItem extends StatelessWidget {
  const AllInbodyListItem({
    super.key,
    required this.newsList,
    required this.itemIndex,
  });
  final AllInbodyEntity newsList;
  final int itemIndex;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            newsList.imagePath!,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(newsList.title!,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('التاريخ: ${newsList.dayDate}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.visibility, color: Colors.blue, size: 28),
              onPressed: () {
                Navigator.pushNamed(context, kAllIndodyDetailsScreenRoute);

                BlocProvider.of<BottomNavCubit>(context).getDetails(newsList);
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red, size: 28),
              onPressed: () {
                final deleteCubit = BlocProvider.of<DeleteInbodyCubit>(context);
                // تأكيد الحذف
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('تأكيد الحذف'),
                    content: const Text('هل أنت متأكد من حذف هذا القياس؟'),
                    actions: [
                      TextButton(
                        child: const Text('إلغاء'),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      TextButton(
                        child: const Text('حذف'),
                        onPressed: () {
                          deleteCubit.deleteInbody(newsList.id!);

                          Navigator.of(context).pop(); // إغلاق النافذة
                          // // تنفيذ عملية الحذف
                          // deleteInbodyItem(inbodyItem['id']);
                        },
                      ),
                    ],
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
