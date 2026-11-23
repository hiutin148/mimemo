import 'package:material_ui/material_ui.dart';
import 'package:mimemo/core/extension/context_extension.dart';
import 'package:mimemo/core/extension/text_style_extension.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.child,
    this.title = '',
    this.onPressed,
    this.height,
    this.width,
    this.radius = 8,
    this.backgroundColor = Colors.white24,
    this.padding = const EdgeInsets.all(12),
    this.borderSide = BorderSide.none,
    this.titleStyle,
    this.enable = true,
    this.disabledBackgroundColor,
  });

  final Widget? child;
  final String title;
  final void Function()? onPressed;
  final double? height;
  final double? width;
  final double radius;
  final Color backgroundColor;
  final Color? disabledBackgroundColor;
  final EdgeInsets padding;
  final BorderSide borderSide;
  final TextStyle? titleStyle;
  final bool enable;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: borderSide,
        ),
        backgroundColor: backgroundColor,
        disabledBackgroundColor: disabledBackgroundColor,
        padding: padding,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        foregroundColor: Colors.black,
      ),
      onPressed: enable ? onPressed : null,
      child:
          child ??
          Center(
            child: Text(
              title,
              style: titleStyle ?? context.textTheme.titleMedium?.w500.white,
            ),
          ),
    );
  }
}
