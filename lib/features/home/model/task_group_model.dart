import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_group_model.freezed.dart';
part 'task_group_model.g.dart';

@freezed
class TaskGroupModel with _$TaskGroupModel {

  const TaskGroupModel._();

  const factory TaskGroupModel({
    required String id,
    required String title,
    required int taskCount,
    required double progress,
    required String iconPath,


    required int iconBackgroundColor,
    required int progressColor,
  }) = _TaskGroupModel;


  Color get iconBgColor => Color(iconBackgroundColor);
  Color get pgrsColor => Color(progressColor);

  factory TaskGroupModel.fromJson(Map<String, dynamic> json) =>
      _$TaskGroupModelFromJson(json);
}