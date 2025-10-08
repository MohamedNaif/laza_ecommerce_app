import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/features/rewards/presentation/widgets/reward_card.dart';

class HomeRewardList extends StatelessWidget {
  const HomeRewardList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return RewardCard();
        },
        separatorBuilder: (BuildContext context, int index) =>
            SizedBox(width: 10),
        itemCount: 10,
      ),
    );
  }
}
