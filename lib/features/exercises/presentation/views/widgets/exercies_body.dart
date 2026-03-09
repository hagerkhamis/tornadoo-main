import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gyms/core/widgets/empty_widget.dart';
import 'package:gyms/features/bottom_nav/presentation/manger/cubit/bottom_nav_cubit.dart';
import 'package:gyms/features/exercises/data/models/my_messages_model/exercise.dart';
import 'package:gyms/features/exercises/domain/entities/days_entity.dart';
import 'package:gyms/features/exercises/presentation/manager/exercise_cubit/exercise_cubit.dart';
import 'package:gyms/features/exercises/presentation/views/widgets/exercises_list_item.dart';
import 'package:hive/hive.dart';

import '../../../../../../core/utils/constants.dart';
import '../../../../../../core/widgets/custom_loading_widget.dart';
import '../../../../auth/login/domain/entities/employee_entity.dart';

class ExerciesBody extends StatefulWidget {
  final DaysEntity daysEntity;
  const ExerciesBody({super.key, required this.daysEntity});

  @override
  State<ExerciesBody> createState() => _ExerciesBodyState();
}

class _ExerciesBodyState extends State<ExerciesBody> {
  var box = Hive.box<EmployeeEntity>(kEmployeeDataBox);
  int activeIndex = 0;

  @override
  void initState() {
    _onInit();
    super.initState();
  }

  void _onInit() async {
    if (box.get(kEmployeeDataBox) != null) {
      await BlocProvider.of<ExerciseCubit>(context).getAllExercise(
          widget.daysEntity.dayNum.toString(),
          widget.daysEntity.weekNumber.toString(),
          box.get(kEmployeeDataBox)!.memId!.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExerciseCubit, ExerciseState>(
      builder: (context, state) {
        if (state is FetchExerciseSuccessful) {
          AllExercisesList exerciesList = state.exercies!;

          return ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            itemCount: exerciesList.length,
            itemBuilder: (context, index) {
              final exercise = exerciesList[index];

              return InkWell(
                onTap: () {
                  Navigator.pushNamed(context, kExercisesDetailsScreenRoute);

                  BlocProvider.of<BottomNavCubit>(context).getDetails(exercise);

                  BlocProvider.of<BottomNavCubit>(context)
                      .getList(exerciesList);
                },
                child: ExercisesItem(
                  ta3amemList: exerciesList,
                  itemIndex: index,
                ),
              );
            },
          );
        } else if (state is FetchExerciseLoading) {
          return const Center(
            child: CustomLoadingWidget(
              loadingText: "جاري تحميل التمارين",
            ),
          );
        } else if (state is FetchExerciseFailed) {
          return const EmptyWidget(
            text: "لا يوجد تمارين",
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
