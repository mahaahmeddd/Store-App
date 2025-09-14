import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/screen_size.dart';
import 'package:storeapp/core/utils/styels.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.widthPercantage = 1,
    this.icon,
    this.color = const Color(0xff3669C9),
  });
  final String text;
  final double widthPercantage;
  final Widget? icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      width: ScreenSize.getWidgetWidth(
        percantage: widthPercantage,
        context: context,
      ),

      height: ScreenSize.getWidgethighet(percantage: .07, context: context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color,
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: Styels.textstyle14.copyWith(color: Colors.white)),
            Gap(10),
            icon ?? SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
