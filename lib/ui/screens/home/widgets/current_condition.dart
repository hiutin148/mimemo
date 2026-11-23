import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mimemo/common/utils/utils.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/core/const/date_format_pattern.dart';
import 'package:mimemo/core/extension/extensions.dart';
import 'package:mimemo/ui/screens/home/home_cubit.dart';
import 'package:mimemo/ui/widgets/app_icon.dart';

class CurrentCondition extends StatefulWidget {
  const new({super.key});

  @override
  State<CurrentCondition> createState() => _CurrentConditionState();
}

class _CurrentConditionState extends State<CurrentCondition> {
  late PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: _buildContent,
      buildWhen: (previous, current) {
        return previous.currentConditions != current.currentConditions ||
            previous.currentConditionsStatus !=
                current.currentConditionsStatus ||
            previous.airQuality != current.airQuality ||
            previous.airQualityStatus != current.airQualityStatus ||
            previous.oneMinuteCast != current.oneMinuteCast ||
            previous.oneMinuteCastStatus != current.oneMinuteCastStatus;
      },
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  Widget _buildContent(BuildContext context, HomeState state) {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateTime.now().toFormatedString(
                  DateFormatPattern.weekDayAndDate,
                ),
                style: AppTextStyle.inter10Medium,
              ),
              const Text('ĐÃ CẬP NHẬT', style: AppTextStyle.inter10Medium),
            ],
          ),
          const Gap(2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                flex: 200,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    FittedBox(
                      child: Text('29°', style: AppTextStyle.bri148Extrabold),
                    ),
                    Text(
                      'Một ngày thật dịu.',
                      style: AppTextStyle.bri20Extrabold,
                    ),
                    Text(
                      'Cảm giác 30°  ·  Cao 30°  Thấp 25°',
                      style: AppTextStyle.inter12Medium,
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 150,
                child: AppIcon(icon: Utils.getIconAsset(1), size: 148),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
