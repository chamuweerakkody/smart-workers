import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/onboarding/onboarding.dart';
import 'package:smart_workers/screens/user_screens/user_main_screen.dart';
import 'package:smart_workers/screens/provider_screens/provider_main_screen.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    _checkSessionAndNavigate();
  }

  void _checkSessionAndNavigate() async {
    final stopwatch = Stopwatch()..start();
    
    // Check and restore database session offline
    bool hasSession = false;
    try {
      hasSession = await SessionManager.restoreSession();
    } catch (e) {
      debugPrint("Session restoration failed: $e");
    }

    final elapsed = stopwatch.elapsedMilliseconds;
    final remainingDelay = 5000 - elapsed;
    if (remainingDelay > 0) {
      await Future.delayed(Duration(milliseconds: remainingDelay));
    }

    if (!mounted) return;

    if (hasSession) {
      if (SessionManager.userRole == "Smart User") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const UserMainScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProviderMainScreen()),
        );
      }
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnBoarding()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.primaryColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppLogo(width: 331, height: 225),
      
              SizedBox(height: 72),
      
              FadeInUp(
                child: CustomText(
                  "Smart Workers",
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: AppColors.yellow,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
