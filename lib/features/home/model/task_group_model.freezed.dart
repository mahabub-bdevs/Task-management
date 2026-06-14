// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_group_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TaskGroupModel _$TaskGroupModelFromJson(Map<String, dynamic> json) {
  return _TaskGroupModel.fromJson(json);
}

/// @nodoc
mixin _$TaskGroupModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  int get taskCount => throw _privateConstructorUsedError;
  double get progress => throw _privateConstructorUsedError;
  String get iconPath => throw _privateConstructorUsedError;
  int get iconBackgroundColor => throw _privateConstructorUsedError;
  int get progressColor => throw _privateConstructorUsedError;

  /// Serializes this TaskGroupModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskGroupModelCopyWith<TaskGroupModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskGroupModelCopyWith<$Res> {
  factory $TaskGroupModelCopyWith(
    TaskGroupModel value,
    $Res Function(TaskGroupModel) then,
  ) = _$TaskGroupModelCopyWithImpl<$Res, TaskGroupModel>;
  @useResult
  $Res call({
    String id,
    String title,
    int taskCount,
    double progress,
    String iconPath,
    int iconBackgroundColor,
    int progressColor,
  });
}

/// @nodoc
class _$TaskGroupModelCopyWithImpl<$Res, $Val extends TaskGroupModel>
    implements $TaskGroupModelCopyWith<$Res> {
  _$TaskGroupModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? taskCount = null,
    Object? progress = null,
    Object? iconPath = null,
    Object? iconBackgroundColor = null,
    Object? progressColor = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            taskCount: null == taskCount
                ? _value.taskCount
                : taskCount // ignore: cast_nullable_to_non_nullable
                      as int,
            progress: null == progress
                ? _value.progress
                : progress // ignore: cast_nullable_to_non_nullable
                      as double,
            iconPath: null == iconPath
                ? _value.iconPath
                : iconPath // ignore: cast_nullable_to_non_nullable
                      as String,
            iconBackgroundColor: null == iconBackgroundColor
                ? _value.iconBackgroundColor
                : iconBackgroundColor // ignore: cast_nullable_to_non_nullable
                      as int,
            progressColor: null == progressColor
                ? _value.progressColor
                : progressColor // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaskGroupModelImplCopyWith<$Res>
    implements $TaskGroupModelCopyWith<$Res> {
  factory _$$TaskGroupModelImplCopyWith(
    _$TaskGroupModelImpl value,
    $Res Function(_$TaskGroupModelImpl) then,
  ) = __$$TaskGroupModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    int taskCount,
    double progress,
    String iconPath,
    int iconBackgroundColor,
    int progressColor,
  });
}

/// @nodoc
class __$$TaskGroupModelImplCopyWithImpl<$Res>
    extends _$TaskGroupModelCopyWithImpl<$Res, _$TaskGroupModelImpl>
    implements _$$TaskGroupModelImplCopyWith<$Res> {
  __$$TaskGroupModelImplCopyWithImpl(
    _$TaskGroupModelImpl _value,
    $Res Function(_$TaskGroupModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaskGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? taskCount = null,
    Object? progress = null,
    Object? iconPath = null,
    Object? iconBackgroundColor = null,
    Object? progressColor = null,
  }) {
    return _then(
      _$TaskGroupModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        taskCount: null == taskCount
            ? _value.taskCount
            : taskCount // ignore: cast_nullable_to_non_nullable
                  as int,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as double,
        iconPath: null == iconPath
            ? _value.iconPath
            : iconPath // ignore: cast_nullable_to_non_nullable
                  as String,
        iconBackgroundColor: null == iconBackgroundColor
            ? _value.iconBackgroundColor
            : iconBackgroundColor // ignore: cast_nullable_to_non_nullable
                  as int,
        progressColor: null == progressColor
            ? _value.progressColor
            : progressColor // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskGroupModelImpl extends _TaskGroupModel {
  const _$TaskGroupModelImpl({
    required this.id,
    required this.title,
    required this.taskCount,
    required this.progress,
    required this.iconPath,
    required this.iconBackgroundColor,
    required this.progressColor,
  }) : super._();

  factory _$TaskGroupModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskGroupModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final int taskCount;
  @override
  final double progress;
  @override
  final String iconPath;
  @override
  final int iconBackgroundColor;
  @override
  final int progressColor;

  @override
  String toString() {
    return 'TaskGroupModel(id: $id, title: $title, taskCount: $taskCount, progress: $progress, iconPath: $iconPath, iconBackgroundColor: $iconBackgroundColor, progressColor: $progressColor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskGroupModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.taskCount, taskCount) ||
                other.taskCount == taskCount) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.iconPath, iconPath) ||
                other.iconPath == iconPath) &&
            (identical(other.iconBackgroundColor, iconBackgroundColor) ||
                other.iconBackgroundColor == iconBackgroundColor) &&
            (identical(other.progressColor, progressColor) ||
                other.progressColor == progressColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    taskCount,
    progress,
    iconPath,
    iconBackgroundColor,
    progressColor,
  );

  /// Create a copy of TaskGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskGroupModelImplCopyWith<_$TaskGroupModelImpl> get copyWith =>
      __$$TaskGroupModelImplCopyWithImpl<_$TaskGroupModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskGroupModelImplToJson(this);
  }
}

abstract class _TaskGroupModel extends TaskGroupModel {
  const factory _TaskGroupModel({
    required final String id,
    required final String title,
    required final int taskCount,
    required final double progress,
    required final String iconPath,
    required final int iconBackgroundColor,
    required final int progressColor,
  }) = _$TaskGroupModelImpl;
  const _TaskGroupModel._() : super._();

  factory _TaskGroupModel.fromJson(Map<String, dynamic> json) =
      _$TaskGroupModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  int get taskCount;
  @override
  double get progress;
  @override
  String get iconPath;
  @override
  int get iconBackgroundColor;
  @override
  int get progressColor;

  /// Create a copy of TaskGroupModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskGroupModelImplCopyWith<_$TaskGroupModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
