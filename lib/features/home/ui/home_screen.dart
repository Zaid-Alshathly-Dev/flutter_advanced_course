import 'package:flutter/material.dart';
import 'package:flutter_advanced_course/core/helpers/spacing.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/doctor_speciality_see_all.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/doctors_list/doctors_bloc_builder.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/doctors_blue_container.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/home_top_bar.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/recommendation%20_doctor_see_all%20.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/spcializations_list/specializations_bloc_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeTopBar(),
              DoctorsBlueContainer(),
              verticalSpace(24.w),
              DoctorSpecialitySeeAll(),
              verticalSpace(14),
              SpecializationsBlocBuilder(),
              verticalSpace(8),
              RecommendationDoctorSeeAll(),
              verticalSpace(8),
              DoctorsBlocBuilder(),
            ],
          ),
        ),
      ),
    );
  }
}
