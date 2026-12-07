import 'package:flutter/material.dart';
import 'package:flutter_advanced_course/core/theming/styles.dart';

class DoctorSpecialitySeeAll extends StatelessWidget {
  const DoctorSpecialitySeeAll({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Doctor Speciality", style: TextStyles.font18DarkSemiBold),
        Spacer(),
        Text("See All", style: TextStyles.font13BlueRegular),
      ],
    );
  }
}
