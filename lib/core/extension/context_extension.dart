import 'package:material_ui/material_ui.dart';
import 'package:mimemo/core/const/app_colors.dart';
import 'package:mimemo/core/const/app_theme.dart';

extension ContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  AppColorSet get colorSet =>
      theme.extension<AppColorSetExtension>()?.colorSet ?? AppColors.sky0;

  TextTheme get textTheme => theme.textTheme;

  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;

  EdgeInsets get padding => MediaQuery.of(this).padding;
}
