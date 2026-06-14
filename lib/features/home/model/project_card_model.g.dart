// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectCardModelImpl _$$ProjectCardModelImplFromJson(
  Map<String, dynamic> json,
) => _$ProjectCardModelImpl(
  id: json['id'] as String,
  category: json['category'] as String,
  title: json['title'] as String,
  progress: (json['progress'] as num).toDouble(),
  iconPath: json['iconPath'] as String,
  backgroundColor: (json['backgroundColor'] as num?)?.toInt() ?? 0xFFEBF3FF,
  progressBarColor: (json['progressBarColor'] as num?)?.toInt() ?? 0xFF007AFF,
  iconBgColor: (json['iconBgColor'] as num?)?.toInt() ?? 0xFFFF2D55,
);

Map<String, dynamic> _$$ProjectCardModelImplToJson(
  _$ProjectCardModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'title': instance.title,
  'progress': instance.progress,
  'iconPath': instance.iconPath,
  'backgroundColor': instance.backgroundColor,
  'progressBarColor': instance.progressBarColor,
  'iconBgColor': instance.iconBgColor,
};
