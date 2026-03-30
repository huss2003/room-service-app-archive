import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/constants/strings.dart';
import 'package:room_service_app/presentation/screens/loginScreen/login_screen_provider.dart';
import 'package:room_service_app/presentation/widgets/button.dart';
import 'package:room_service_app/presentation/widgets/rs_scaffold.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/text_input_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginScreenProvider>(
      create: (context) => Injector.resolve<LoginScreenProvider>(),
      builder: (context, child) {
        return RsScaffold(
          resizeToAvoidBottomInset: true,
          showBackground: true,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // const Spacer(),
                const VerticalSpacing.xl(),
                const VerticalSpacing.xl(),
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
                const VerticalSpacing.xl(),
                const Text(
                  Strings.welcomeString,
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 28,
                  ),
                  textAlign: TextAlign.center,
                ),
                const VerticalSpacing.xl(),
                const VerticalSpacing.xl(),
                const Text(
                  "Login",
                  style: TextStyle(
                    color: AppColors.accentBright,
                    fontWeight: FontWeight.w500,
                    fontSize: 28,
                  ),
                  textAlign: TextAlign.center,
                ),
                const VerticalSpacing.xl(),
                TextInputField(
                  hint: "User ID",
                  keyboardType: TextInputType.name,
                  controller:
                      LoginScreenProvider.of(context).usernameController,
                ),
                const VerticalSpacing.l(),
                TextInputField(
                  hint: "Password",
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  obscureTextToggle: true,
                  controller:
                      LoginScreenProvider.of(context).passwordController,
                ),
                const VerticalSpacing.xl(),
                const VerticalSpacing.xl(),
                Center(
                  child: Button(
                    label: "Login",
                    color: AppColors.accent,
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 56),
                    radius: const BorderRadius.all(Radius.circular(160)),
                    shadow: const BoxShadow(color: AppColors.transparent),
                    onClick: () => LoginScreenProvider.of(context).login(),
                  ),
                ),
                const VerticalSpacing.xl(),
                // const Spacer(),
              ],
            ),
          ),
        );
      },
    );
  }
}
