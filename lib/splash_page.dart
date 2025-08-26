import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'core/constants/app_colors.dart';
import 'dummy_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    navigateToNextPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            children: [
              TextSpan(
                text: 'S',
                style: TextStyle(
                  color: AppColors.redColor,
                  fontFamily: 'LogoFont',
                ),
              ),
              TextSpan(
                text: 'taff',
                style: TextStyle(
                  color: AppColors.deepBlue,
                  fontFamily: 'LogoFont',
                ),
              ),
              TextSpan(
                text: 'Sync',
                style: TextStyle(
                  color: AppColors.deepBlue,
                  fontFamily: 'LogoFont', //00006A
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void navigateToNextPage() {
    Future.delayed(Duration(seconds: 3)).then(
      (value) => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: ((context) => const DummyPage())),
      ),
    );
  }
}
