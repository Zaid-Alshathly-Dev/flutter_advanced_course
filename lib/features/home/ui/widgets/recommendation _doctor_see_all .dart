import 'package:flutter/material.dart';
import 'package:flutter_advanced_course/core/theming/styles.dart';

class RecommendationDoctorSeeAll extends StatelessWidget {
  const RecommendationDoctorSeeAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Recommendation Doctor", style: TextStyles.font18DarkSemiBold),
        Spacer(),
        Text("See All", style: TextStyles.font13BlueRegular),
      ],
    );
  }
}
