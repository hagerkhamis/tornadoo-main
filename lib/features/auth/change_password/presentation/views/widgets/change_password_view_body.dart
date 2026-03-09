import 'package:flutter/material.dart';
import 'package:gyms/core/widgets/custom_simple_app_bar.dart';

import '../../../../../../core/utils/assets.dart';
import '../../../../../../core/widgets/custom_elevated_container.dart';
import 'change_password_form.dart';

class ChangePasswordViewBody extends StatelessWidget {
  const ChangePasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        alignment: Alignment.topLeft,
        clipBehavior: Clip.none,
        children: [
          CustomSimpleAppBar(
              appBarTitle: "تغيير كلمة المرور",
              backHandler: () {
                Navigator.pop(context);
              }),
          Center(
            child: Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height * .3,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomElevatedContainer(
                    containerChild: const Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: ChangePasswordForm(),
                    ),
                    containerHeight: MediaQuery.of(context).size.height * 0.4,
                    containerWidth: MediaQuery.of(context).size.width * 0.85,
                  ),
                ],
              ),
            ),
          ),
          Center(
              child: Padding(
            padding: const EdgeInsets.only(top: 40.0),
            child: Image.asset(
              AssetsData.logo,
              height: 250,
              width: 250,
            ),
          )),
        ],
      ),
    );
  }
}
