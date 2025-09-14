import 'package:flutter/material.dart';
import 'package:storeapp/core/utils/styels.dart';

class CustomCartRow extends StatelessWidget {
  const CustomCartRow({
    super.key,
    required this.leftText,
    required this.rightText,
    this.leftTextcolor,
  });
  final String leftText;
  final String rightText;
  final Color? leftTextcolor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            leftText,
            style: Styels.textstyle16.copyWith(
              color: leftTextcolor ?? Color(0xff808080),
            ),
          ),
          Text('\$ $rightText', style: Styels.textstyle16),
        ],
      ),
    );
  }
}
