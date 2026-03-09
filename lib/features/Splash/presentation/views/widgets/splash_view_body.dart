import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/utils/assets.dart';
import '../../../../../core/utils/constants.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  // late Timer _timer;
  Future checkFirstSeen(context) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    bool seen = (pref.getBool('seen') ?? false);
    if (seen) {
      Navigator.pushReplacementNamed(context, kHomeScreen);
      // Navigator.of(context).pushReplacement(
      //     new MaterialPageRoute(builder: (context) => new Home()));
    } else {
      await pref.setBool('seen', true);

      Future.delayed(
        const Duration(seconds: 2),
      );
      await pref.setBool('seen', true);
      // ignore: use_build_context_synchronously
      Navigator.pushNamed(context, kIntroScreen);

      // Navigator.of(context).pushReplacement(
      //     new MaterialPageRoute(builder: (context) => new IntroScreen()));
    }
  }

  @override
  void initState() {
    super.initState();
    // _timer = Timer(const Duration(seconds: 3), () {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (context) => const MyHomePage()),
    //   );
    // });
    Future.delayed(
      const Duration(seconds: 3),
      () {
        checkFirstSeen(context);
      },
    );
  }

  @override
  void dispose() {
    // _timer.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Bottom-left yellow arcs
        Positioned(
          bottom: 0,
          left: 0,
          child: SizedBox(
            width: 400,
            height: 400,
            child: Stack(
              children: [
                Positioned(
                  bottom: -120,
                  left: -120,
                  child: Container(
                    width: 350,
                    height: 350,
                    decoration: const BoxDecoration(
                      color: Colors.yellow,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -100,
                  left: -100,
                  child: Container(
                    width: 290,
                    height: 290,
                    decoration: BoxDecoration(
                      color: Colors.yellow[700],
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Center Logo
        Center(
          child: Roulette(
            child: Image.asset(
              AssetsData.logo,
              width: 180.w,
            ),
          ),
        ),
      ],
    );
  }
}
