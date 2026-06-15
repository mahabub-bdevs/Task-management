import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'schedule_task_model.freezed.dart';

@freezed
class ScheduleTaskModel with _$ScheduleTaskModel {
  const factory ScheduleTaskModel({
    required String id,
    required String projectTitle,
    required String taskName,
    required String time,
    required String status,
    required String iconPath,

    required Color statusColor,
    required Color statusBackgroundColor,
    required Color iconBackgroundColor,
  }) = _ScheduleTaskModel;
}
