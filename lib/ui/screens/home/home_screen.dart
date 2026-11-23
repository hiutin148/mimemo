import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_widget/home_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mimemo/common/blocs/main/main_cubit.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/core/extension/context_extension.dart';
import 'package:mimemo/generated/assets.gen.dart';
import 'package:mimemo/router/app_router.gr.dart';
import 'package:mimemo/ui/screens/home/home_cubit.dart';
import 'package:mimemo/ui/screens/home/widgets/current_condition.dart';
import 'package:mimemo/ui/screens/home/widgets/home_current_conditions.dart';
import 'package:mimemo/ui/screens/home/widgets/home_daily_forecast.dart';
import 'package:mimemo/ui/screens/home/widgets/home_hourly_forecast.dart';
import 'package:mimemo/ui/screens/home/widgets/memo_card.dart';
import 'package:mimemo/ui/screens/home/widgets/sun_moon_status.dart';
import 'package:mimemo/ui/widgets/widgets.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  late final HomeCubit _cubit;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<MainCubit, MainState>(
      listener: (context, state) => _cubit.init().then(
        (value) => HomeWidget.saveWidgetData<double>(
          'temperature',
          _cubit.state.currentConditions?.temperature?.metric?.value ?? 0,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              context.pushRoute(
                SearchLocationRoute(homeCubit: context.read<HomeCubit>()),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(Assets.icons.logo),
                Row(
                  spacing: 2,
                  children: [
                    SvgPicture.asset(Assets.icons.icPin, width: 16, height: 16),
                    const Text('Hà Nội', style: AppTextStyle.inter14Medium),
                  ],
                ),
                SvgPicture.asset(Assets.icons.icGear, width: 22, height: 22),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: AppRefreshIndicator(
            onRefresh: () => _cubit.init(),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CurrentCondition(),
                    const Gap(22),
                    const MemoCard(),
                    const Gap(22),
                    const HomeHourlyForecast(),
                    const Gap(12),
                    Row(
                      spacing: 12,
                      children: [
                        // Expanded(
                        //   child: Container(
                        //     decoration: BoxDecoration(
                        //       color: context.colorSet.surface,
                        //       borderRadius: BorderRadius.circular(28),
                        //     ),
                        //     padding: const EdgeInsets.all(16),
                        //     child: Column(
                        //       crossAxisAlignment: .start,
                        //       spacing: 8,
                        //       children: [
                        //         Text(
                        //           'GIÓ ĐÔNG BẮC',
                        //           style: AppTextStyle.inter10Medium.copyWith(
                        //             color: context.colorSet.muted,
                        //           ),
                        //         ),
                        //         Row(
                        //           crossAxisAlignment: .end,
                        //           spacing: 8,
                        //           children: [
                        //             const Text(
                        //               '12',
                        //               style: AppTextStyle.bri40Extrabold,
                        //             ),
                        //             Text(
                        //               'km/h',
                        //               style: AppTextStyle.inter12Medium
                        //                   .copyWith(height: 1),
                        //             ),
                        //           ],
                        //         ),
                        //         const DottedProgressIndicator(),
                        //         Text(
                        //           'Gió nhẹ, dễ chịu',
                        //           style: AppTextStyle.inter10Medium.copyWith(
                        //             color: context.colorSet.muted,
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: context.colorSet.surface,
                              borderRadius: BorderRadius.circular(28),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: .start,
                              spacing: 8,
                              children: [
                                Text(
                                  'GIÓ ĐÔNG BẮC',
                                  style: AppTextStyle.inter10Medium.copyWith(
                                    color: context.colorSet.muted,
                                  ),
                                ),
                                Row(
                                  crossAxisAlignment: .end,
                                  spacing: 8,
                                  children: [
                                    const Text(
                                      '12',
                                      style: AppTextStyle.bri40Extrabold,
                                    ),
                                    Text(
                                      'km/h',
                                      style: AppTextStyle.inter12Medium
                                          .copyWith(height: 1),
                                    ),
                                  ],
                                ),
                                const DottedProgressIndicator(),
                                Text(
                                  'Gió nhẹ, dễ chịu',
                                  style: AppTextStyle.inter10Medium.copyWith(
                                    color: context.colorSet.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _cubit = context.read<HomeCubit>();
  }
}
