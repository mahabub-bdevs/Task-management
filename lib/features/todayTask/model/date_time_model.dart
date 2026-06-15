import 'package:freezed_annotation/freezed_annotation.dart';

part 'date_time_model.freezed.dart';
part 'date_time_model.g.dart';

@freezed
class DateTimeModel with _$DateTimeModel {
  const factory DateTimeModel({
    required String id,
    required String month,
    required String date,
    required String day,
    @Default(false) bool isSelected,
  }) = _DateTimeModel;

  factory DateTimeModel.fromJson(Map<String, dynamic> json) =>
      _$DateTimeModelFromJson(json);
}
