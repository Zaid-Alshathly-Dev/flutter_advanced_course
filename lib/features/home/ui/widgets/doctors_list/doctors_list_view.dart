import 'package:flutter/material.dart';
import 'package:flutter_advanced_course/features/home/data/models/specializations_response_model.dart';
import 'package:flutter_advanced_course/features/home/ui/widgets/doctors_list/doctors_list_view_item.dart';

class DoctorsListView extends StatelessWidget {
  final List<Doctors?>? doctorlist;
  const DoctorsListView({super.key, this.doctorlist});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: doctorlist?.length,
        itemBuilder: (context, index) {
          return DoctorsListViewItem(doctorsModel: doctorlist?[index]);
        },
      ),
    );
  }
}
