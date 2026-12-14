import 'package:json_annotation/json_annotation.dart';
import '../helpers/extensions.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final String? message;
  final int? code;
  final bool? status;
  final Map<String, dynamic>? errors;

  ApiErrorModel({
    this.message,
    this.code,
    this.status,
    this.errors,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  /// يجمع رسائل التحقق من Laravel في سطور واضحة، أو يرجع الرسالة العامة
  String getAllErrorMessages() {
    if (errors.isNullOrEmpty()) {
      return message ?? 'Unknown Error occurred'; 
    }

    final errorMessages = errors!.entries.map((entry) {
      final value = entry.value;
      if (value is List) {
        return value.join(', ');
      }
      return value.toString();
    });

    return errorMessages.join('\n');
  }
}