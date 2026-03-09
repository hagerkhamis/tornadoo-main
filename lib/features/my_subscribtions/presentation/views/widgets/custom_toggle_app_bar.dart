import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gyms/core/utils/constants.dart';

import '../../../../../../core/locale/app_localizations.dart';

// ignore: must_be_immutable
class CustomToggleAppBar extends StatelessWidget {
  CustomToggleAppBar(
      {super.key, required this.appBarTitle, this.leadingWidget});
  Widget? leadingWidget;
  final String appBarTitle;
  @override
  Widget build(BuildContext context) {
    late AppLocalizations locale;
    locale = AppLocalizations.of(context)!;
    final screenSize = MediaQuery.of(context).size;
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: kPrimaryColor,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.light,
      ),
      leadingWidth: screenSize.width * .2,
      leading: leadingWidget,
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child:

                //   const Icon(Icons.arrow_forward,color: Colors.black,),
                Icon(
              locale.isEnLocale
                  ? FontAwesomeIcons.arrowRightLong
                  : FontAwesomeIcons.arrowLeftLong,
              color: Colors.white,
            ),
          ),
        ),
      ],
      backgroundColor: kPrimaryColor,
      title: Center(
        child: Text(
          appBarTitle,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
