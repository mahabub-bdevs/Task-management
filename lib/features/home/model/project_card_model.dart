import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_card_model.freezed.dart';
part 'project_card_model.g.dart';

@freezed
class ProjectCardModel with _$ProjectCardModel {
  const ProjectCardModel._();

  const factory ProjectCardModel({
    required String id,
    required String category,
    required String title,
    required double progress,
    required String iconPath,
    @Default(0xFFEBF3FF) int backgroundColor,
    @Default(0xFF007AFF) int progressBarColor,
    @Default(0xFFFF2D55) int iconBgColor,
  }) = _ProjectCardModel;

  Color get bgColor => Color(backgroundColor);
  Color get progressColor => Color(progressBarColor);
  Color get icnBgColor => Color(iconBgColor);

  factory ProjectCardModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectCardModelFromJson(json);
}
