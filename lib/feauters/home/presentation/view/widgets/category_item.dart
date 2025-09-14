import 'package:flutter/material.dart';
import 'package:storeapp/core/utils/styels.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.categoryname,
    required this.isSelected,
    required this.onTap,
  });

  final String categoryname;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? const Color(0xff3669C9) : Colors.transparent,
          ),
          duration: const Duration(milliseconds: 350),
          child: Text(
            categoryname,
            style: Styels.textstyle16.copyWith(
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
