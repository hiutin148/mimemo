import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mimemo/common/blocs/main/main_cubit.dart';
import 'package:mimemo/core/const/app_spacing.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/core/const/consts.dart';
import 'package:mimemo/core/extension/context_extension.dart';
import 'package:mimemo/generated/assets.gen.dart';
import 'package:mimemo/locator.dart';
import 'package:mimemo/main.dart';
import 'package:mimemo/repositories/current_condition_repository.dart';
import 'package:mimemo/repositories/forecast_repository.dart';
import 'package:mimemo/router/app_router.gr.dart';
import 'package:mimemo/ui/screens/bottom_nav/bottom_nav_cubit.dart';
import 'package:mimemo/ui/screens/daily/daily_cubit.dart';
import 'package:mimemo/ui/screens/home/home_cubit.dart';
import 'package:mimemo/ui/screens/hourly/hourly_cubit.dart';

@RoutePage()
class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class BottomNavView extends StatefulWidget {
  const BottomNavView({super.key});

  @override
  State<BottomNavView> createState() => _BottomNavViewState();
}

class _BottomNavScreenState extends State<BottomNavScreen>
    with RouteAware, WidgetsBindingObserver {
  static const _refreshThreshold = Duration(minutes: 15);
  late final DailyCubit _dailyCubit;
  late final MainCubit _mainCubit;
  late final HomeCubit _homeCubit;

  late final HourlyCubit _hourlyCubit;
  DateTime? _lastFetchTime;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => BottomNavCubit()),
        BlocProvider.value(value: _homeCubit),
        BlocProvider.value(value: _dailyCubit),
        BlocProvider.value(value: _hourlyCubit),
      ],
      child: const BottomNavView(),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      _checkAndRefreshData();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void didPopNext() {
    super.didPopNext();
    _checkAndRefreshData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _mainCubit = context.read<MainCubit>();

    _dailyCubit = DailyCubit(
      forecastRepository: locator<ForecastRepository>(),
      mainCubit: _mainCubit,
    );
    _homeCubit = HomeCubit(
      forecastRepository: locator<ForecastRepository>(),
      mainCubit: _mainCubit,
      currentConditionRepository: locator<CurrentConditionRepository>(),
    );
    _hourlyCubit = HourlyCubit(
      dailyCubit: _dailyCubit,
      forecastRepository: locator<ForecastRepository>(),
      mainCubit: _mainCubit,
    );

    _initialLoad();
  }

  void _checkAndRefreshData() {
    if (_lastFetchTime == null ||
        DateTime.now().difference(_lastFetchTime!) > _refreshThreshold) {
      _lastFetchTime = DateTime.now();
      _mainCubit.refresh();
    }
  }

  Future<void> _initialLoad() async {
    _lastFetchTime = DateTime.now();
    await _mainCubit.init();
  }
}

class _BottomNavViewState extends State<BottomNavView> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MainCubit, MainState>(
      listener: (context, state) {
        if (state.positionInfo != null &&
            state.errorType != MainErrorType.none) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Lỗi tải dữ liệu')),
          );
        }
      },
      builder: (context, state) {
        return BlocBuilder<BottomNavCubit, int>(
          builder: (context, bottomNavState) {
            final positionInfo = state.positionInfo;
            final position = positionInfo?.localizedName ?? 'Chọn vị trí';
            final city = positionInfo?.parentCity?.localizedName != null
                ? ', ${positionInfo!.parentCity!.localizedName}'
                : '';

            return AutoTabsScaffold(
              extendBody: true,
              routes: const [
                HomeRoute(),
                HourlyRoute(),
                DailyRoute(),
                RadarRoute(),
              ],
              drawer: const SizedBox.shrink(),
              bottomNavigationBuilder: (context, tabsRouter) =>
                  CustomBottomNavBar(
                    currentIndex: tabsRouter.activeIndex,
                    onItemTap: tabsRouter.setActiveIndex,
                  ),
            );
          },
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const new({required this.currentIndex, required this.onItemTap, super.key});

  final int currentIndex;
  final void Function(int index) onItemTap;

  static const double _tabHeight = 48;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      margin: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        16 + MediaQuery.of(context).padding.bottom,
      ),
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: context.colorSet?.raised ?? Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final tabWidth = constraints.maxWidth / 4;
              return Stack(
                children: [
                  AnimatedPositioned(
                    left: currentIndex * tabWidth,
                    top: 0,
                    bottom: 0,
                    duration: const Duration(milliseconds: 100),
                    child: Container(
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context)
                                .extension<AppColorSetExtension>()
                                ?.colorSet
                                .ink ??
                            Colors.black,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      width: constraints.maxWidth / 4,
                      height: _tabHeight,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNavItem(
                        context,
                        Assets.icons.icMenuSun,
                        'Today',
                        currentIndex == 0,
                        () => onItemTap(0),
                      ),
                      _buildNavItem(
                        context,
                        Assets.icons.icMenuForecast,
                        'Forecast',
                        currentIndex == 1,
                        () => onItemTap(1),
                      ),
                      _buildNavItem(
                        context,
                        Assets.icons.icMemo,
                        'Memo',
                        currentIndex == 2,
                        () => onItemTap(2),
                      ),
                      _buildNavItem(
                        context,
                        Assets.icons.icPin,
                        'Location',
                        currentIndex == 3,
                        () => onItemTap(3),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    String svgPath,
    String title,
    bool isSelected,
    VoidCallback onTap,
  ) {
    final colorSet = context.colorSet;
    final color = !isSelected
        ? colorSet?.ink ?? Colors.black
        : colorSet?.background ?? Colors.white;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: _tabHeight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                svgPath,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              Text(
                title,
                style: AppTextStyle.inter10Medium.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
