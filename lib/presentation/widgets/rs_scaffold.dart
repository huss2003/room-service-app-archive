import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';

class RsScaffold extends StatelessWidget {
  final GlobalKey<ScaffoldState>? scaffoldKey;
  final Widget? body;
  final PreferredSizeWidget? appBar;
  final Widget? drawer;
  final Widget? floatingActionButton;
  final bool? resizeToAvoidBottomInset;
  final bool showBackground;
  final Color backgroundColor;

  const RsScaffold({
    Key? key,
    this.scaffoldKey,
    this.body,
    this.appBar,
    this.drawer,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset = false,
    this.showBackground = false,
    this.backgroundColor = AppColors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset ?? false,
      appBar: appBar,
      drawer: drawer,
      backgroundColor: backgroundColor ?? AppColors.white,
      floatingActionButton: floatingActionButton,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: AppColors.blueGradient,
              )),
            ),
          ),
          if (showBackground)
            Positioned.fill(
              child: SvgPicture.asset(
                "assets/bg.svg",
                fit: BoxFit.fill,
              ),
            ),
          Positioned.fill(
            child: SafeArea(
              bottom: false,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.hideKeyboard(),
                child: (body != null) ? body! : Container(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
