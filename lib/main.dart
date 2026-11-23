import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mimemo/common/blocs/main/main_cubit.dart';
import 'package:mimemo/common/utils/utils.dart';
import 'package:mimemo/core/const/consts.dart';
import 'package:mimemo/firebase_options.dart';
import 'package:mimemo/generated/l10n.dart';
import 'package:mimemo/locator.dart';
import 'package:mimemo/repositories/forecast_repository.dart';
import 'package:mimemo/repositories/notification_repository.dart';
import 'package:mimemo/repositories/position_repository.dart';
import 'package:mimemo/router/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(
    url: Config.supabaseUrl,
    publishableKey: Config.supabaseAnonKey,
  );
  unawaited(MobileAds.instance.initialize());
  Bloc.observer = AppBlocObserver();
  initLocator();
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  new({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => MainCubit(
              positionRepository: locator<PositionRepository>(),
              forecastRepository: locator<ForecastRepository>(),
              notificationRepository: locator<NotificationRepository>(),
            ),
          ),
        ],
        child: MaterialApp.router(
          title: 'Weather App',
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: AppTheme.of(AppColors.skyThemes[1]),
          routerConfig: _appRouter.config(
            navigatorObservers: () => [routeObserver],
          ),
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            // ignore: deprecated_member_use
            return MaterialUiCompatibilityBridge(child: child!);
          },
        ),
      ),
    );
  }
}
