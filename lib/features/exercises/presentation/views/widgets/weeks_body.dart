import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gyms/core/utils/gaps.dart';
import 'package:gyms/core/widgets/empty_widget.dart';
import 'package:gyms/features/app_home/presentation/views/widgets/custom_tab_button.dart';
import 'package:gyms/features/bottom_nav/presentation/manger/cubit/bottom_nav_cubit.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/days.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/weeks_cat.dart';
import 'package:gyms/features/exercises/presentation/manager/week_cubit/weeks_cubit.dart';
import 'package:gyms/features/exercises/presentation/views/widgets/days_card.dart';
import 'package:hive/hive.dart';

import '../../../../../../core/utils/constants.dart';
import '../../../../../../core/widgets/custom_loading_widget.dart';
import '../../../../auth/login/domain/entities/employee_entity.dart';
import '../../manager/days_cubit/days_cubit.dart';

// ignore: must_be_immutable
class WeeksBody extends StatefulWidget {
  const WeeksBody({super.key});

  @override
  State<WeeksBody> createState() => _WeeksBodyState();
}

class _WeeksBodyState extends State<WeeksBody> {
  var box = Hive.box<EmployeeEntity>(kEmployeeDataBox);
  int activeIndex = 0;

  @override
  void initState() {
    _onInit();
    super.initState();
  }

  void _onInit() async {
    if (box.get(kEmployeeDataBox) != null) {
      await BlocProvider.of<WeeksCubit>(context)
          .getAllWeeks(box.get(kEmployeeDataBox)!.memId!.toString());
      await BlocProvider.of<DaysCubit>(context)
          .getAllDays("1", box.get(kEmployeeDataBox)!.memId!.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    //  getAllMessages(context);

    return Column(
      children: [
        Gaps.vGap10,
        SizedBox(
          height: 40,
          child: BlocBuilder<WeeksCubit, WeeksState>(
            builder: (context, state) {
              if (state is FetchWeeksSuccessful) {
                AllWeeksList weeksList = state.weeks!;

                return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.weeks!.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: GestureDetector(
                          onTap: () {
                            activeIndex = index;
                            setState(() {});

                            BlocProvider.of<DaysCubit>(context).getAllDays(
                                weeksList[index].weekNum.toString(),
                                box.get(kEmployeeDataBox)!.memId!);
                          },
                          child: CustomTabButton(
                            selected: activeIndex == index,
                            label: weeksList[index].title!,
                          ),
                        ),
                      );
                    });
              } else if (state is FetchExerciseCatLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is FetchExerciseCatFailed) {
                return const SizedBox();
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            },
          ),
        ),
        Gaps.vGap10,
        SizedBox(
          height: 500,
          child: BlocBuilder<DaysCubit, DaysState>(
            builder: (context, state) {
              if (state is FetchDaysSuccessful) {
                AllDaysList daysList = state.days!;

                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: state.days!.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () async {
                        Navigator.pushNamed(context, kExercisesListScreenRoute,
                            arguments: state.days![index]);

                        BlocProvider.of<BottomNavCubit>(context)
                            .getDetails(state.days![index]);

                        BlocProvider.of<BottomNavCubit>(context)
                            .getList(state.days);
                      },
                      child: DaysCard(
                        offersList: daysList[index],
                      ),
                    );
                  },
                );
              } else if (state is FetchLoading) {
                return const Center(
                  child: CustomLoadingWidget(
                    loadingText: "جاري تحميل التمارين",
                  ),
                );
              } else if (state is FetchFailed) {
                return const EmptyWidget(
                  text: "لا يوجد تمارين",
                );
              } else {
                return const SizedBox();
              }
            },
          ),
        ),
      ],
    );
  }
}
