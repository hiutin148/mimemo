import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mimemo/common/blocs/main/main_cubit.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/generated/assets.gen.dart';
import 'package:mimemo/locator.dart';
import 'package:mimemo/repositories/app_setting_repository.dart';
import 'package:mimemo/router/app_router.gr.dart';
import 'package:mimemo/ui/screens/splash/splash_cubit.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit(
        appSettingRepository: locator<AppSettingRepository>(),
        mainCubit: context.read<MainCubit>(),
      )..init(),
      child: const SplashView(),
    );
  }
}

class SplashView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, bool?>(
      listener: (context, state) {
        if (state ?? false) {
          unawaited(context.replaceRoute(const OnboardingRoute()));
        } else if (state == false) {
          unawaited(context.replaceRoute(const BottomNavRoute()));
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Center(child: Assets.images.splash.image()),
            const Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: Text(
                'Thời tiết, ghi nhớ cho bạn',
                style: AppTextStyle.inter14Medium,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
