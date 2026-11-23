import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:mimemo/common/blocs/main/main_cubit.dart';
import 'package:mimemo/common/utils/utils.dart';
import 'package:mimemo/core/const/app_colors.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/core/const/app_theme.dart';
import 'package:mimemo/core/extension/context_extension.dart';
import 'package:mimemo/core/extension/text_style_extension.dart';
import 'package:mimemo/generated/assets.gen.dart';
import 'package:mimemo/generated/l10n.dart';
import 'package:mimemo/locator.dart';
import 'package:mimemo/repositories/app_setting_repository.dart';
import 'package:mimemo/router/app_router.gr.dart';
import 'package:mimemo/services/geolocation_service.dart';
import 'package:mimemo/ui/screens/onboarding/onboarding_cubit.dart';
import 'package:mimemo/ui/widgets/app_button.dart';

class WelcomeData {
  new({
    required this.image,
    required this.smallText,
    required this.bigText,
    required this.mediumText,
  });

  final String image;
  final String smallText;
  final String bigText;
  final String mediumText;
}

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(
        appSettingRepository: locator<AppSettingRepository>(),
        mainCubit: context.read<MainCubit>(),
        geoLocationService: locator<GeoLocationService>(),
      ),
      child: const OnboardingView(),
    );
  }
}

class OnboardingView extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  final _welcomeDataList = [
    WelcomeData(
      image: Assets.images.welcome1.path,
      smallText: '01 / DỰ BÁO THEO TỪNG PHÚT',
      bigText: 'Mưa tới từng phút',
      mediumText: 'Biết mưa bắt đầu và tạnh lúc nào.\nRa ngoài đúng lúc, về nhà khô ráo.',
    ),
    WelcomeData(
      image: Assets.images.welcome1.path,
      smallText: '02 / NHẮC BẠN SỚM MỘT CHÚT',
      bigText: 'Cảnh báo kịp thời',
      mediumText:
          'Sớm một chút trước mưa dông.\nĐủ thời gian đổi kế hoạch cho mình.',
    ),
    WelcomeData(
      image: Assets.images.welcome1.path,
      smallText: '03 / MỘT GHI NHỚ, CẢ NGÀY NHẸ',
      bigText: 'Ghi nhớ thời tiết của bạn',
      mediumText: 'Viết một lời nhắc, ghim vào Hôm nay.\nMimemo nhớ giúp những điều nhỏ.',
    ),
  ];

  final _page = ValueNotifier<double>(0);

  void _pageControllerListener() {
    _page.value = _pageController.page ?? 0;
  }

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_pageControllerListener);
  }

  @override
  void dispose() {
    _pageController.removeListener(_pageControllerListener);
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _page,
      builder: (context, value, child) {
        return BlocBuilder<OnboardingCubit, int>(
          builder: (context, index) {
            final colorSet = value == 1
                ? AppColors.sky2
                : switch (index) {
                    0 => AppColors.sky2,
                    1 => AppColors.sky3,
                    2 => AppColors.sky0,
                    _ => AppColors.sky0,
                  };
            return Scaffold(
              backgroundColor: colorSet.background,
              body: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          SvgPicture.asset(
                            Assets.icons.logo,
                            colorFilter: ColorFilter.mode(
                              colorSet.ink,
                              BlendMode.srcIn,
                            ),
                          ),
                          if (value < 1)
                            InkWell(
                              onTap: _nextPage,
                              child: Text(
                                'Bỏ qua',
                                style: AppTextStyle.inter13Medium.copyWith(
                                  color: colorSet.ink,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        children: [
                          WelcomeScreen(
                            onNext: _nextPage,
                            data: _welcomeDataList[index],
                            colorSet: colorSet,
                          ),
                          NotificationPermissionScreen(
                            onNext: _nextPage,
                            onSkip: _nextPage,
                          ),
                          LocationPermissionScreen(
                            onNext: () async {

                            },
                            onSkip: _nextPage,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),
                      child: switch (value) {
                        0 => _buildWelcomeFooter(index, colorSet),
                        1 => _buildNotificationPermissionFooter(
                          index,
                          colorSet,
                        ),
                        2 => _buildLocationPermissionFooter(index, colorSet),
                        _ => const SizedBox.shrink(),
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Widget _buildWelcomeFooter(int index, AppColorSet colorSet) {
    return Column(
      spacing: 22,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () {
            if (index < 2) {
              context.read<OnboardingCubit>().nextWelcome();
            } else {
              _nextPage();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: colorSet.ink,
            foregroundColor: colorSet.background,
          ),
          child: Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(index < 2 ? 'Tiếp tục' : 'Bắt đầu cùng Mimemo'),
              const Icon(Icons.arrow_forward),
            ],
          ),
        ),
        Text(
          'Không quảng cáo. Chỉ những điều bạn cần.',
          style: AppTextStyle.inter11Medium.copyWith(color: colorSet.ink),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildNotificationPermissionFooter(int index, AppColorSet colorSet) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () async {
            _nextPage();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: colorSet.ink,
            foregroundColor: colorSet.background,
          ),
          child: const Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text('Bật thông báo'), Icon(Icons.arrow_forward)],
          ),
        ),
        ElevatedButton(
          onPressed: () {
            if (index < 2) {
              context.read<OnboardingCubit>().nextWelcome();
            } else {
              _nextPage();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: colorSet.raised,
            foregroundColor: colorSet.ink,
          ),
          child: const Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text('Để sau'), Icon(Icons.arrow_forward)],
          ),
        ),
        Text(
          'Bạn có thể đổi quyền trong Cài đặt.',
          style: AppTextStyle.inter11Medium.copyWith(color: colorSet.ink),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLocationPermissionFooter(int index, AppColorSet colorSet) {
    Future<void> requestPermission(BuildContext context) async {
      try {
        await OverlayLoading.runWithLoading(
          context,
          () => context.read<OnboardingCubit>().requestLocationPermission(),
        );
      } on Exception catch (e) {
        logger.e(e);
      }
    }

    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () async {
            await requestPermission(context);
            context.read<OnboardingCubit>().setIsFirstOpen();
            await OverlayLoading.runWithLoading(
              context,
                  () => context.read<MainCubit>().init(),
            );
            if (context.mounted) {
              unawaited(
                context.replaceRoute(const BottomNavRoute()),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: colorSet.ink,
            foregroundColor: colorSet.background,
          ),
          child: const Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Cho phép khi dùng ứng dụng'),
              Icon(Icons.arrow_forward),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () {
            if (index < 2) {
              context.read<OnboardingCubit>().nextWelcome();
            } else {
              _nextPage();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: colorSet.raised,
            foregroundColor: colorSet.ink,
          ),
          child: const Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text('Chọn thủ công'), Icon(Icons.arrow_forward)],
          ),
        ),
        Text(
          'Bạn có thể đổi quyền trong Cài đặt.',
          style: AppTextStyle.inter11Medium.copyWith(color: colorSet.ink),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const new({
    required this.onNext,
    required this.data,
    required this.colorSet,
    super.key,
  });

  final VoidCallback onNext;
  final WelcomeData data;
  final AppColorSet colorSet;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: colorSet.background),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AccuWeather Logo
              Center(child: Image.asset(data.image)),
              const Gap(20),
              Text(
                data.smallText,
                style: AppTextStyle.inter10Medium.copyWith(
                  color: colorSet.muted,
                ),
              ),
              const Gap(12),
              Text(
                data.bigText,
                style: AppTextStyle.inter40Extrabold.copyWith(
                  color: colorSet.ink,
                ),
              ),
              const Gap(12),
              Text(
                data.mediumText,
                style: AppTextStyle.inter14Medium.copyWith(color: colorSet.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeaturesScreen extends StatelessWidget {
  const new({required this.onNext, required this.onSkip, super.key});

  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            Colors.black.withValues(alpha: 0.5),
            Colors.black,
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),
              // Features list
              Expanded(
                child: Column(
                  children: [
                    _buildFeatureItem(
                      context,
                      Icons.location_on,
                      S.of(context).hyperlocalForecasts,
                      S.of(context).getPreciseWeatherForYourExactLocation,
                      const Color(0xFF00CED1),
                    ),
                    const Gap(32),
                    _buildFeatureItem(
                      context,

                      Icons.access_time,
                      S.of(context).hourlyDailyForecasts,
                      S.of(context).planAheadWithDetailed15dayForecasts,
                      const Color(0xFFFFD700),
                    ),
                    const Gap(32),
                    _buildFeatureItem(
                      context,

                      Icons.warning,
                      S.of(context).severeWeatherAlerts,
                      S.of(context).staySafeWithRealtimeWeatherWarnings,
                      const Color(0xFFFF6347),
                    ),
                    const Gap(32),
                    _buildFeatureItem(
                      context,

                      Icons.radar,
                      S.of(context).interactiveRadar,
                      S.of(context).trackStormsWithOurAdvancedRadarMaps,
                      const Color(0xFF32CD32),
                    ),
                  ],
                ),
              ),

              // Continue Button
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  onPressed: onNext,
                  child: Text(
                    S.of(context).continueT,
                    style: context.textTheme.bodyLarge?.w700,
                  ),
                ),
              ),

              const Gap(40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    Color iconColor,
  ) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        const Gap(16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.textTheme.titleMedium?.white),
              const Gap(4),
              Text(description, style: context.textTheme.titleSmall?.white),
            ],
          ),
        ),
      ],
    );
  }
}

class LocationPermissionScreen extends StatelessWidget {
  const new({required this.onNext, required this.onSkip, super.key});

  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.sky0.background),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DỰ BÁO SÁT NƠI BẠN ĐỨNG',
                style: AppTextStyle.inter10Medium.copyWith(
                  color: AppColors.sky0.muted,
                ),
              ),
              const Gap(12),
              const Text(
                'Bầu trời nơi bạn đang ở.',
                style: AppTextStyle.inter36Extrabold,
              ),
              const Gap(12),
              const Text(
                'Cho Mimemo biết vị trí để nhắc mưa\nvà dự báo đúng khu vực của bạn.',
                style: AppTextStyle.inter14Medium,
              ),
              const Gap(20),
              Center(
                child: Assets.images.locationPermission.image(
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const Gap(24),
              Transform.rotate(
                angle: -0.03,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.sky0.note,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      const Text(
                        'Chỉ khi bạn cho phép.',
                        style: AppTextStyle.inter20Extrabold,
                      ),
                      Text(
                        'Không theo dõi liên tục.\nKhông chia sẻ vị trí với bên khác.',
                        style: AppTextStyle.inter12Medium.copyWith(
                          color: AppColors.sky0.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationPermissionScreen extends StatelessWidget {
  const new({required this.onNext, required this.onSkip, super.key});

  final VoidCallback onNext;
  final VoidCallback onSkip;

  Future<void> _initNotification(BuildContext context) async {
    await OverlayLoading.runWithLoading(
      context,
      () => context.read<OnboardingCubit>().initNotification(),
    );
    onNext.call();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.of(AppColors.sky2),
      child: Container(
        decoration: BoxDecoration(color: AppColors.sky2.background),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              top: 12,
              bottom: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NHẮC ĐÚNG LÚC, KHÔNG LÀM PHIỀN',
                  style: AppTextStyle.inter10Medium.copyWith(
                    color: AppColors.sky2.muted,
                  ),
                ),
                const Gap(12),
                const Text(
                  'Một lời nhắc, đúng lúc.',
                  style: AppTextStyle.inter36Extrabold,
                ),
                const Gap(12),
                const Text(
                  'Để Mimemo nhắc trước cơn mưa,\ncảnh báo quan trọng và ghi nhớ đã ghim.',
                  style: AppTextStyle.inter14Medium,
                ),
                const Gap(20),
                Center(
                  child: Assets.images.notificationPermission.image(
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const Gap(24),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.sky2.surface,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Mưa sắp tới',
                            style: AppTextStyle.inter13Medium.copyWith(
                              color: AppColors.sky2.muted,
                            ),
                          ),
                          Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.sky2.ink,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Cảnh báo mưa dông',
                            style: AppTextStyle.inter13Medium.copyWith(
                              color: AppColors.sky2.muted,
                            ),
                          ),
                          Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.sky2.ink,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Ghi nhớ đã ghim',
                            style: AppTextStyle.inter13Medium.copyWith(
                              color: AppColors.sky2.muted,
                            ),
                          ),
                          Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.sky2.ink,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
