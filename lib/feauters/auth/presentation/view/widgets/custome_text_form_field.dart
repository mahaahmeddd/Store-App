import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:storeapp/core/utils/styels.dart';

class CustomeTextFormField extends StatelessWidget {
  const CustomeTextFormField({
    super.key,
    required this.hintText,
    this.isVisable = true,
    this.headTitle = true,
    required this.inputType,
    this.prefixIcon,
    this.onchanged,
    this.authTextField = true,
    this.controller,
    this.validator,
  });
  final String hintText;
  final bool isVisable;
  final TextInputType inputType;
  final bool headTitle;
  final Icon? prefixIcon;
  final bool authTextField;
  final void Function(String)? onchanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        headTitle == true
            ? Text(
                hintText,
                style: Styels.textstyle16.copyWith(fontWeight: FontWeight.w500),
              )
            : SizedBox.shrink(),
        const Gap(4),
        TextFormField(
          validator: validator,
          controller: controller,
          onChanged: onchanged,
          keyboardType: inputType,
          obscureText: isVisable,
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: authTextField == false
                ? SizedBox.shrink()
                : isVisable == true
                ? SizedBox.shrink()
                : Icon(Icons.remove_red_eye_outlined, color: Color(0xff999999)),
            hintText: headTitle == true
                ? "Enter your ${hintText.toLowerCase()}"
                : hintText,
            hintStyle: Styels.textstyle16.copyWith(
              color: Color(0xff999999),
              fontWeight: FontWeight.w500,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              gapPadding: 5,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              gapPadding: 5,
            ),
          ),
        ),
      ],
    );
  }
}
