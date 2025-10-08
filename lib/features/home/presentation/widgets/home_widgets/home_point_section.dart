import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/widgets/commen_widgets/point_card.dart';

class HomePointSection extends StatelessWidget {
  final int totalPoints;
  final int availablePoints;

  const HomePointSection({
    super.key,
    required this.totalPoints,
    required this.availablePoints,
  });

  @override
  Widget build(BuildContext context) {
    return PointsCard(
      totalPoints: totalPoints,
      availablePoints: availablePoints,
      cards: [
        CustomPointCard(
          title: "النقاط العامة".tr(),
          points: 6000,
          svgPath: AppAssets.arrowPointTransfer,
        ),
        CustomPointCard(
          title: "النقاط الخاصة".tr(),
          points: 2000,
          svgPath: AppAssets.giftIcon,
        ),
      ],
    );
  }
}
