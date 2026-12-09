import 'package:json_annotation/json_annotation.dart';

part 'specializations_response_model.g.dart';

@JsonSerializable()
class SpecializationsResponseModel {
  @JsonKey(name: 'code')
  final int? code;

  @JsonKey(name: 'status')
  final bool? status;

  @JsonKey(name: 'message')
  final String? message;

  @JsonKey(name: 'data')
  final List<SpecializationsData?>? specializationDataList;

  SpecializationsResponseModel({
    this.code,
    this.status,
    this.message,
    this.specializationDataList,
  });

  factory SpecializationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SpecializationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SpecializationsResponseModelToJson(this);
}

@JsonSerializable()
class SpecializationsData {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'the_name')
  final String? name;

  @JsonKey(name: 'the_status')
  final String? status;

  @JsonKey(name: 'students')
  final List<Doctors?>? doctorsList;

  SpecializationsData({
    this.id,
    this.name,
    this.status,
    this.doctorsList,
  });

  factory SpecializationsData.fromJson(Map<String, dynamic> json) =>
      _$SpecializationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$SpecializationsDataToJson(this);
}

@JsonSerializable()
class Doctors {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'name')
  final String? name;

  @JsonKey(name: 'phone')
  final String? phone;

  @JsonKey(name: 'address')
  final String? address;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'notes')
  final String? notes;

  Doctors({
    this.id,
    this.name,
    this.phone,
    this.address,
    this.notes,
    this.email,
  });

  factory Doctors.fromJson(Map<String, dynamic> json) =>
      _$DoctorsFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorsToJson(this);
}