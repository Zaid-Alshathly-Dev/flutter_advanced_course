import 'package:flutter/material.dart';
import 'package:flutter_advanced_course/core/helpers/spacing.dart';
import 'package:flutter_advanced_course/core/theming/colors.dart';
import 'package:flutter_advanced_course/core/theming/styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DoctorSpecialityListView extends StatelessWidget {
  const DoctorSpecialityListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 8,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsetsDirectional.only(start: index == 0 ? 0 : 24.w),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: ColorsManager.lightBlue,
                  child: ClipOval(
                    child: Transform.translate(
                      offset: const Offset(-30, 0), // غيّر الرقم -10 إلى -12 أو -8 حتى تتوسط الدائرة تماماً
                      child: Transform.scale(
                        scale: 1.7, // <-- زِد هذا الرقم (مثل 1.3 أو 1.5) لتكبير الأيقونة حتى تملأ الدائرة بالشكل الذي يعجبك
                        child: SvgPicture.asset(
                          'assets/Svgs/general_speciality.svg',
                          height: 100.h,
                          width: 100.w,
                        ),
                      ),
                    ),
                  ),
                ),
                verticalSpace(8),
                Text('specialization', style: TextStyles.font12DarkBlueRegular),
              ],
            ),
          );
        },
      ),
    );
  }
}
