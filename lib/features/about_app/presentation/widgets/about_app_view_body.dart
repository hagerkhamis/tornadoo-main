import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gyms/core/widgets/custom_simple_app_bar.dart';
import 'package:gyms/features/bottom_nav/presentation/manger/cubit/bottom_nav_cubit.dart';

import '../../../../core/utils/media_query_sizes.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../manager/cubit/about_app_cubit.dart';

class AboutAppViewBody extends StatelessWidget {
  const AboutAppViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<AboutAppCubit>(context).getAboutAppData();
    SizeConfig().init(context);
    return Column(
      children: [
        CustomSimpleAppBar(
          appBarTitle: "عن التطبيق ",
          backHandler: () {
            if (Navigator.canPop(context)) {
              // الحالة دي معناها إن الشاشة دي اتفتحت بـ push
              Navigator.pop(context);
            } else {
              // الشاشة دي اتعرضت كواحدة من التابات، نرجّع المستخدم للتاب المناسب
              BlocProvider.of<BottomNavCubit>(context).updateBottomNavIndex(4);
            }
          },
        ),
        BlocBuilder<AboutAppCubit, AboutAppState>(
          builder: (context, state) {
            if (state is AboutAppSuccessful) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: 13.h, bottom: SizeConfig.screenHeight! * 0.05),
                        child: Text(
                          state.data![0].appName!,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          state.data![0].aboutApp!,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              );
            } else if (state is AboutAppLoading) {
              return const CustomLoadingWidget();
            } else {
              return const CustomErrorWidget();
            }
          },
        )
      ],
    );
  }
}
