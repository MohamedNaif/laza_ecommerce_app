import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_search_field.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/filter_icon.dart';

class SearchAndFilterSection extends StatelessWidget {
  const SearchAndFilterSection({
    super.key,
    required this.onTapFilter,
    this.onChange,
    this.onSubmitted,
    this.svgIcon = AppAssets.filterIcon,
  });

  final Function()? onTapFilter;
  final Function(String value)? onChange;
  final Function(String value)? onSubmitted;
  final String svgIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomSearchInput(
            controller: TextEditingController(),
            onChange: onChange,
            onSubmitted: onSubmitted,
          ),
        ),
        const SizedBox(width: 12),
        FilterIcon(onTap: onTapFilter, svgIcon: svgIcon),
      ],
    );
  }
}
