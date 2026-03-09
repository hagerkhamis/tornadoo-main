import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gyms/core/utils/assets.dart';
import 'package:gyms/core/utils/constants.dart';
import 'package:gyms/core/widgets/custom_loading_widget.dart';
import 'package:gyms/features/auth/login/domain/entities/employee_entity.dart';
import 'package:gyms/features/bottom_nav/presentation/manger/cubit/bottom_nav_cubit.dart';
import 'package:gyms/features/subscribtions/presentation/manager/ta3mem_cubit/subscribtions_cubit.dart';
import 'package:hive/hive.dart';

import '../../../../../core/utils/gaps.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    var box = Hive.box<EmployeeEntity>(kEmployeeDataBox);
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Gaps.vGap5,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'مرحبا، ${box.get(kEmployeeDataBox)!.name}!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    Text(
                      'حان الوقت لتحدي نفسك.',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, kProfileScreenRoute);
                        },
                        child: const Icon(Icons.person, color: Colors.amber)),
                    const SizedBox(width: 10),
                    InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                              context, kNotificationScreenRoute);
                        },
                        child: const Icon(Icons.notifications_none,
                            color: Colors.white)),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMenuItem(
                      Icons.bar_chart,
                      'احصائيات',
                      () {
                        Navigator.pushNamed(context, kAllIndodyScreenRoute);
                      },
                    ),
                    const VerticalDivider(
                      thickness: 2,
                      width: 1,
                      indent: 5,
                      endIndent: 5,
                      color: Colors.amber,
                    ),
                    _buildMenuItem(Icons.receipt_long, 'اشتراكاتي', () {
                      Navigator.pushNamed(context, kMySubscribtionsScreen);
                    }),
                    const VerticalDivider(
                      thickness: 2,
                      width: 1,
                      indent: 5,
                      endIndent: 5,
                      color: Colors.amber,
                    ),
                    _buildMenuItem(Icons.person, 'الملف الشخصي', () {
                      Navigator.pushNamed(context, kProfileScreenRoute);
                    }),
                    const VerticalDivider(
                      thickness: 2,
                      width: 1,
                      indent: 5,
                      endIndent: 5,
                      color: Colors.amber,
                    ),
                    _buildMenuItem(
                      Icons.fitness_center,
                      'الاشتراكات',
                      () {},
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            Gaps.vGap20,
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Colors.black, Colors.amber],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.directions_run,
                              size: 50, color: Colors.white),
                          const SizedBox(height: 12),
                          const Text(
                            'التمارين',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                kExercisesScreenRoute,
                              );
                            },
                            child: const Text(
                              'المزيد',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/slider.png', // your image path
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
            Gaps.vGap10,
            SizedBox(
              height: 35,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      // Navigate or trigger action
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.amber),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'الاشتراكات',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  // "المزيد" Text
                  InkWell(
                    onTap: () {
                      // Navigate or trigger action
                      Navigator.pushNamed(
                        context,
                        kSubscribtionsScreen,
                      );
                    },
                    child: const Text(
                      'المزيد',
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.amber,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),

                  // "الاشتراكات" Outlined Button
                ],
              ),
            ),
            Gaps.hGap20,
            BlocBuilder<SubscribtionsCubit, SubscribtionsState>(
              builder: (context, state) {
                if (state is FetchLoading) {
                  return const CustomLoadingWidget();
                } else if (state is FetchSuccessful) {
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(5),
                    itemCount: state.data!.length > 3 ? 3 : state.data!.length,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            kSubscribtionsDetailsScreenRoute,
                          );
                          BlocProvider.of<BottomNavCubit>(context)
                              .getDetails(state.data![index]);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.data![index].title ?? "",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textDirection: TextDirection.rtl,
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              const Icon(Icons.calendar_today,
                                                  size: 16),
                                              const SizedBox(width: 4),
                                              Text(
                                                '${state.data![index].numDays} يوم',
                                                style: const TextStyle(
                                                    fontSize: 14),
                                                textDirection:
                                                    TextDirection.rtl,
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              const Icon(Icons.attach_money,
                                                  size: 16),
                                              const SizedBox(width: 4),
                                              Text(
                                                '${state.data![index].price} شيكل',
                                                style: const TextStyle(
                                                    fontSize: 14),
                                                textDirection:
                                                    TextDirection.rtl,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.person, size: 16),
                                          const SizedBox(width: 4),
                                          Text(
                                            state.data![index].specialToStd ??
                                                "",
                                            style:
                                                const TextStyle(fontSize: 14),
                                            textDirection: TextDirection.rtl,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Image section with star
                              Stack(
                                children: [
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
                                  // const Positioned(
                                  //   top: 8,
                                  //   left: 8,
                                  //   child: Icon(
                                  //     Icons.star,
                                  //     color: Colors.amber,
                                  //     size: 24,
                                  //   ),
                                  // ),
                                ],
                              ),

                              // Text section
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: Column(
                      children: [
                        Image.asset(
                          AssetsData.logo,
                          height: 150,
                          width: 150,
                          //  color: Colors.white,
                        ),
                        const Text(
                          "لا يوجد اشتراكات جديده",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Container slider(BuildContext context) {
    return Container(
      height: 150,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Image.asset(
        "assets/images/slider.png",
        fit: BoxFit.fill,
      ),
    );
  }
}

Widget _buildMenuItem(IconData icon, String label, VoidCallback onTap,
    {Color? color}) {
  return InkWell(
    onTap: () {
      onTap();
    },
    child: Column(
      children: [
        Icon(icon, color: color ?? Colors.amber, size: 28),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white),
          textDirection: TextDirection.rtl,
        ),
      ],
    ),
  );
}
