import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/specializations_response_model.dart';
import 'home_api_constants.dart';

part 'home_api_service.g.dart';

@RestApi()
abstract class HomeApiService {
  factory HomeApiService(Dio dio, {String? baseUrl}) = _HomeApiService;

  @GET(HomeApiConstants.coursesEP)
  Future<SpecializationsResponseModel> getSpecializations();
}