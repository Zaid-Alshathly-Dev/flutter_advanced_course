import 'package:flutter_advanced_course/core/helpers/extensions.dart';
import 'package:flutter_advanced_course/core/networking/api_error_handler.dart';
import 'package:flutter_advanced_course/features/home/data/models/specializations_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repos/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {

  List<SpecializationsData?>? specializationsList =  [];

  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(const HomeState.initial());

  void getSpecializations() async {
    emit(const HomeState.specializationsLoading());
    final response = await _homeRepo.getSpecializations();
    response.when(
      success: (specializationsResponseModel) {

      specializationsList = specializationsResponseModel.specializationDataList?? [];

      getDoctorsList(specializationId:specializationsList?.first?.id );

        emit(HomeState.specializationsSuccess(specializationsList));
      },
      failure: (errorHandler) {
        emit(HomeState.specializationsError(errorHandler));
      },
    );
  }

  void getDoctorsList({required int? specializationId}) {
  List<Doctors?>? doctorsList =
      getDoctorsListBySpecializationId(specializationId);

  if (!doctorsList.isNullOrEmpty()) {
    emit(HomeState.doctorsSuccess(doctorsList));
  } else {
    emit(HomeState.doctorsError(ErrorHandler.handle('No doctors found')));
  }
}

/// إرجاع قائمة الأطباء الخاصة بمعرف التخصص المحدد
List<Doctors?>? getDoctorsListBySpecializationId(specializationId) {
  return specializationsList
      ?.firstWhere((specialization) => specialization?.id == specializationId)
      ?.doctorsList;
}
}

