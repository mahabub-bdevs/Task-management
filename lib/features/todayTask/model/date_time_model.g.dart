// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'date_time_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DateTimeModelImpl _$$DateTimeModelImplFromJson(Map<String, dynamic> json) =>
    _$DateTimeModelImpl(
      id: json['id'] as String,
      month: json['month'] as String,
      date: json['date'] as String,
      day: json['day'] as String,
      isSelected: json['isSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$$DateTimeModelImplToJson(_$DateTimeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'month': instance.month,
      'date': instance.date,
      'day': instance.day,
      'isSelected': instance.isSelected,
    };
