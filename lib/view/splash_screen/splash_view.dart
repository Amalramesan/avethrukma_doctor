import 'package:doctor_avetarukma/gen/assets.gen.dart';
import 'package:doctor_avetarukma/res/routes/app_routes.dart';
import 'package:doctor_avetarukma/view_model/services/auth_storage_services.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _startSplashLogic();
  }

  Future<void> _startSplashLogic() async {
    await _controller.forward();
    await Future.delayed(const Duration(milliseconds: 800));

    final user = await AuthDataStorage.getUser();
    if (!mounted) return;
    if (user != null && user.access.isNotEmpty) {
      context.go(AppRoutes.homebar);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final angle = _animation.value * 3.14;
            final showSecondImage = angle > 1.57;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(angle),
              child: showSecondImage
                  ? Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(3.14),
                      child: Assets.images.avethrukma.image(
                        height: 300,
                        width: 300,
                      ),
                    )
                  : Assets.images.logo.image(height: 200, width: 200),
            );
          },
        ),
      ),
    );
  }
}
