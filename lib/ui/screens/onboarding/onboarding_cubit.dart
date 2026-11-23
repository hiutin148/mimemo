import 'dart:async';

import 'package:mimemo/common/blocs/main/main_cubit.dart';
import 'package:mimemo/core/base/bases.dart';
import 'package:mimemo/repositories/app_setting_repository.dart';
import 'package:mimemo/services/geolocation_service.dart';

class OnboardingCubit extends BaseCubit<int> {
  new({
    required this._appSettingRepository,
    required this._mainCubit,
    required this._geoLocationService,
  }) : super(0);
  final AppSettingRepository _appSettingRepository;
  final MainCubit _mainCubit;
  final GeoLocationService _geoLocationService;

  void setIsFirstOpen() {
    unawaited(_appSettingRepository.setIsFirstTimeOpenApp(isFirst: false));
  }

  Future<void> initNotification() async {
    await _mainCubit.initFcm();
  }

  Future<void> requestLocationPermission() {
    return _geoLocationService.requestPermission();
  }

  void nextWelcome() {
    emit(state + 1);
  }
}
