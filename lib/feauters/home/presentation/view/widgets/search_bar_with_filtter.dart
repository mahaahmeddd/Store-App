import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:storeapp/core/utils/screen_size.dart';
import 'package:storeapp/feauters/auth/presentation/view/widgets/custome_text_form_field.dart';
import 'package:storeapp/feauters/home/presentation/view_model/products_cubit/products_cubit.dart';

class SearchBarWithFiltter extends StatelessWidget {
  const SearchBarWithFiltter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: ScreenSize.getWidgetWidth(percantage: .72, context: context),
          child: CustomeTextFormField(
            onchanged: (value) =>
                context.read<ProductsCubit>().searchProducts(value),
            hintText: 'Search for clothes...',
            inputType: TextInputType.text,
            headTitle: false,
            isVisable: false,
            authTextField: false,
            prefixIcon: Icon(
              FontAwesomeIcons.magnifyingGlass,
              color: Color(0xff999999),
            ),
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xff3669C9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SvgPicture.asset('assets/images/Filter.svg'),
        ),
      ],
    );
  }
}
