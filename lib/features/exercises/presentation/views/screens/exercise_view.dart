import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:gyms/core/widgets/custom_simple_app_bar.dart';
import 'package:gyms/features/exercises/domain/entities/days_entity.dart';
import 'package:gyms/features/exercises/presentation/views/widgets/exercies_body.dart';

class ExerciseView extends StatelessWidget {
  final DaysEntity details;
  const ExerciseView({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;

    return FadeInUp(
      duration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: PreferredSize(
            preferredSize: screenSize * .07,
            child: CustomSimpleAppBar(
              appBarTitle: "التمارين",
              backHandler: () {
                Navigator.pop(context);
              },
            )),
        body: ExerciesBody(
          daysEntity: details,
        ),
      ),
    );
  }
}
