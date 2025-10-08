import 'package:flutter/material.dart';

class RewardCard extends StatelessWidget {
  const RewardCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      color: Colors.white,
      child: const Center(child: Text('Reward')),
    );
  }
}
