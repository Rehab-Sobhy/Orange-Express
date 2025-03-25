import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:flutter/material.dart';

class TraderFooterWidget extends StatelessWidget {
  const TraderFooterWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
        child: Text('اسم التاجر', style: TextStyles.headlineLargeDark(context)),
      ),
      Expanded(
        child:
            Text('رقم التليفون', style: TextStyles.headlineLargeDark(context)),
      ),
    ]);
  }
}
