import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mimemo/common/utils/utils.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/core/const/consts.dart';
import 'package:mimemo/core/extension/context_extension.dart';
import 'package:mimemo/core/extension/datetime_extension.dart';
import 'package:mimemo/ui/screens/bottom_nav/bottom_nav_cubit.dart';
import 'package:mimemo/ui/screens/bottom_nav/bottom_nav_tab.dart';
import 'package:mimemo/ui/screens/home/home_cubit.dart';
import 'package:mimemo/ui/screens/hourly/hourly_cubit.dart';
import 'package:mimemo/ui/widgets/app_icon.dart';
import 'package:mimemo/ui/widgets/app_inkwell.dart';

class HomeHourlyForecast extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return previous.next12HoursForecast != current.next12HoursForecast ||
            previous.next12HoursForecastStatus !=
                current.next12HoursForecastStatus;
      },
      builder: (context, state) {
        final next12HoursForecast = state.next12HoursForecast;
        return Container(
          padding: const EdgeInsets.fromLTRB(0, 16, 0, 24),
          decoration: BoxDecoration(
            color: context.colorSet.surface,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Hôm nay theo giờ',
                  style: AppTextStyle.inter13Medium,
                ),
              ),
              SizedBox(
                height: 80,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: next12HoursForecast.length,
                  itemBuilder: (context, index) {
                    final forecast = next12HoursForecast[index];
                    final dateTime = DateTime.tryParse(forecast.dateTime ?? '')
                        ?.toLocal();
                    final displayTime = dateTime != null
                        ? dateTime.toFormatedString(DateFormatPattern.hour12)
                        : '';
                    final tem = forecast.temperature?.value?.toString() ?? '';
                    return AppInkWell(
                      onTap: () {
                        context.read<BottomNavCubit>().switchTab(
                          BottomNavTab.hourly.index,
                        );
                        context.read<HourlyCubit>().selectAndForceShowDetail(
                          forecast,
                        );
                      },

                      child: Column(
                        spacing: 5,
                        children: [
                          Text(displayTime, style: AppTextStyle.inter10Medium),
                          AppIcon(
                            icon: Utils.getIconAsset(forecast.weatherIcon ?? 0),
                            size: 24,
                          ),
                          Text('$tem °', style: AppTextStyle.bri18Extrabold),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => const Gap(16),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
