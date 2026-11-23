import 'dart:math';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mimemo/core/const/app_text_style.dart';
import 'package:mimemo/core/extension/context_extension.dart';
import 'package:mimemo/generated/assets.gen.dart';

class MemoCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: pi / 80,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        decoration: BoxDecoration(
          color: context.colorSet.note,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 8,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  'MIMEMO NHẮC NHẸ',
                  style: AppTextStyle.inter10Medium.copyWith(
                    color: context.colorSet.muted,
                  ),
                ),
                SvgPicture.asset(
                  Assets.icons.icMemo,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(
                    context.colorSet.ink,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
            Text(
              'Trời mát, đi bộ một chút nhé',
              style: AppTextStyle.bri20Extrabold.copyWith(
                color: context.colorSet.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
