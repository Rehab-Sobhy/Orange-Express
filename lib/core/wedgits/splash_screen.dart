import 'package:Orange_Express/core/helpers/extensions.dart';
import 'package:Orange_Express/core/helpers/network_controller.dart';
import 'package:flutter/material.dart';

import '../Routing/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    if (mounted) {
      Future.delayed(const Duration(seconds: 3), () {
        NetworkController.checkNetwork().then((value) {
          if (!value) {
            context.pushReplacementNamed(Routes.loginScreen);
          } else {
            context.pushReplacementNamed(Routes.noConnectivityScreen);
          }
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/splash.jpg'),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
