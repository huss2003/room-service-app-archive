import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/constants/strings.dart';
import 'package:room_service_app/presentation/screens/splashScreen/splash_screen_provider.dart';
import 'package:room_service_app/presentation/widgets/rs_scaffold.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/version_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SplashScreenProvider>(
      create: (context) => Injector.resolve<SplashScreenProvider>()..init(context),
      lazy: false,
      builder: (context, child) {
        return RsScaffold(
          showBackground: true,
          body: SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Spacer(),
                  CircleAvatar(
                    radius: 60,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        "assets/logo.jpeg",
                        fit: BoxFit.fitWidth,
                        alignment: Alignment.topCenter,
                        height: 120,
                        width: 120,
                      ),
                    ),
                  ),
                  const VerticalSpacing.l(),
                  const Text(
                    Strings.appName,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 24,
                      letterSpacing: 2,
                    ),
                  ),
                  const VerticalSpacing.l(),
                  SizedBox(
                    width: 110,
                    child: LinearProgressIndicator(
                      backgroundColor: AppColors.white.withOpacity(0.3),
                      color: AppColors.white.withOpacity(0.7),
                    ),
                  ),
                  const Spacer(),
                  const VersionWidget(),
                  const VerticalSpacing.xl(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
