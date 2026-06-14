// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_group_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskGroupModelImpl _$$TaskGroupModelImplFromJson(Map<String, dynamic> json) =>
    _$TaskGroupModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      taskCount: (json['taskCount'] as num).toInt(),
      progress: (json['progress'] as num).toDouble(),
      iconPath: json['iconPath'] as String,
      iconBackgroundColor: (json['iconBackgroundColor'] as num).toInt(),
      progressColor: (json['progressColor'] as num).toInt(),
    );

Map<String, dynamic> _$$TaskGroupModelImplToJson(
  _$TaskGroupModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'taskCount': instance.taskCount,
  'progress': instance.progress,
  'iconPath': instance.iconPath,
  'iconBackgroundColor': instance.iconBackgroundColor,
  'progressColor': instance.progressColor,
};
