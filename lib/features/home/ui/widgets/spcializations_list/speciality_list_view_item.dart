// import 'package:flutter/material.dart';
// import 'package:flutter_advanced_course/core/helpers/spacing.dart';
// import 'package:flutter_advanced_course/core/theming/colors.dart';
// import 'package:flutter_advanced_course/core/theming/styles.dart';
// import 'package:flutter_advanced_course/features/home/data/models/specializations_response_model.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';

// class SpecialityListViewItem extends StatelessWidget {
//   final SpecializationsData? specializationsData;
//   final int itemIndex;
//   final int selectedIndex;

//   const SpecialityListViewItem({
//     super.key,
//     this.specializationsData,
//     required this.itemIndex,
//     required this.selectedIndex,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final bool isSelected = itemIndex == selectedIndex;

//     return Padding(
//       padding: EdgeInsetsDirectional.only(start: itemIndex == 0 ? 0 : 24.w),
//       child: Column(
//         children: [
//           isSelected
//               ? Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: ColorsManager.darkBlue),
//                     shape: BoxShape.circle,
//                   ),
//                   child: CircleAvatar(
//                     radius: 28.r,
//                     backgroundColor: ColorsManager.lightBlue,
//                     child: SvgPicture.asset(
//                       'assets/svgs/general_speciality.svg',
//                       height: 42.h,
//                       width: 42.w,
//                     ),
//                   ),
//                 )
//               : CircleAvatar(
//                   radius: 28.r,
//                   backgroundColor: ColorsManager.lightBlue,
//                   child: SvgPicture.asset(
//                     'assets/svgs/general_speciality.svg',
//                     height: 40.h,
//                     width: 40.w,
//                   ),
//                 ),
//           verticalSpace(8),
//           Text(
//             specializationsData?.name ?? 'Specialization',
//             style: isSelected
//                 ? TextStyles.font14DarkBlueBold
//                 : TextStyles.font12DarkBlueRegular,
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_advanced_course/core/helpers/spacing.dart';
import 'package:flutter_advanced_course/core/theming/colors.dart';
import 'package:flutter_advanced_course/core/theming/styles.dart';
import 'package:flutter_advanced_course/features/home/data/models/specializations_response_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SpecialityListViewItem extends StatelessWidget {
  final SpecializationsData? specializationsData;
  final int itemIndex;
  final int selectedIndex;
  const SpecialityListViewItem({
    super.key,
    this.specializationsData,
    required this.itemIndex,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: itemIndex == 0 ? 0 : 24.w),
      child: Column(
        children: [
          itemIndex == selectedIndex
              ? CircleAvatar(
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
                )
              : CircleAvatar(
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
          Text(
            specializationsData?.name ?? 'specialization',
            style: itemIndex == selectedIndex
                ? TextStyles.font14DarkBlueBold
                : TextStyles.font12DarkBlueRegular,
          ),
        ],
      ),
    );
  }
}
