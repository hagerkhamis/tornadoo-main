import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gyms/core/utils/gaps.dart';
import 'package:gyms/core/widgets/custom_error_widget.dart';
import 'package:gyms/core/widgets/custom_loading_widget.dart';
import 'package:gyms/core/widgets/custom_simple_app_bar.dart';
import 'package:gyms/features/privacy_and_policy/presentation/manager/cubit/privacy_and_policy_cubit.dart';

import '../../../../core/utils/media_query_sizes.dart';

class PrivacyAndPolicyViewBody extends StatefulWidget {
  const PrivacyAndPolicyViewBody({super.key});

  @override
  State<PrivacyAndPolicyViewBody> createState() =>
      _PrivacyAndPolicyViewBodyState();
}

class _PrivacyAndPolicyViewBodyState extends State<PrivacyAndPolicyViewBody> {
  @override
  void initState() {
    _onInit();
    super.initState();
  }

  void _onInit() async {
    BlocProvider.of<PrivacyAndPolicyCubit>(context).getPrivacyAndPolicyData();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomSimpleAppBar(
            appBarTitle: " السياسة والخصوصية",
            backHandler: () {
              Navigator.pop(context);
            },
          ),
          BlocBuilder<PrivacyAndPolicyCubit, PrivacyAndPolicyState>(
            builder: (context, state) {
              if (state is PrivacyAndPolicySuccessful) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gaps.vGap15,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            width: 600,
                            child: Text(state.data!.responseData,
                                textAlign: TextAlign.justify,
                                style: const TextStyle(
                                    fontSize: 14.0,
                                    color: Colors.white,
                                    // letterSpacing: 1.0,
                                    height:
                                        2.5 //You can set your custom height here
                                    )),
                          )
                        ],
                      ),
                    )
                  ],
                );
              } else if (state is PrivacyAndPolicyLoading) {
                return const CustomLoadingWidget();
              } else {
                return const CustomErrorWidget();
              }
            },
          )
        ],
      ),
    );
  }
}
