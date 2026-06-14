// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProjectCardModel _$ProjectCardModelFromJson(Map<String, dynamic> json) {
  return _ProjectCardModel.fromJson(json);
}

/// @nodoc
mixin _$ProjectCardModel {
  String get id => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  double get progress => throw _privateConstructorUsedError;
  String get iconPath => throw _privateConstructorUsedError;
  int get backgroundColor => throw _privateConstructorUsedError;
  int get progressBarColor => throw _privateConstructorUsedError;
  int get iconBgColor => throw _privateConstructorUsedError;

  /// Serializes this ProjectCardModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProjectCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectCardModelCopyWith<ProjectCardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectCardModelCopyWith<$Res> {
  factory $ProjectCardModelCopyWith(
    ProjectCardModel value,
    $Res Function(ProjectCardModel) then,
  ) = _$ProjectCardModelCopyWithImpl<$Res, ProjectCardModel>;
  @useResult
  $Res call({
    String id,
    String category,
    String title,
    double progress,
    String iconPath,
    int backgroundColor,
    int progressBarColor,
    int iconBgColor,
  });
}

/// @nodoc
class _$ProjectCardModelCopyWithImpl<$Res, $Val extends ProjectCardModel>
    implements $ProjectCardModelCopyWith<$Res> {
  _$ProjectCardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProjectCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? title = null,
    Object? progress = null,
    Object? iconPath = null,
    Object? backgroundColor = null,
    Object? progressBarColor = null,
    Object? iconBgColor = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            progress: null == progress
                ? _value.progress
                : progress // ignore: cast_nullable_to_non_nullable
                      as double,
            iconPath: null == iconPath
                ? _value.iconPath
                : iconPath // ignore: cast_nullable_to_non_nullable
                      as String,
            backgroundColor: null == backgroundColor
                ? _value.backgroundColor
                : backgroundColor // ignore: cast_nullable_to_non_nullable
                      as int,
            progressBarColor: null == progressBarColor
                ? _value.progressBarColor
                : progressBarColor // ignore: cast_nullable_to_non_nullable
                      as int,
            iconBgColor: null == iconBgColor
                ? _value.iconBgColor
                : iconBgColor // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProjectCardModelImplCopyWith<$Res>
    implements $ProjectCardModelCopyWith<$Res> {
  factory _$$ProjectCardModelImplCopyWith(
    _$ProjectCardModelImpl value,
    $Res Function(_$ProjectCardModelImpl) then,
  ) = __$$ProjectCardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String category,
    String title,
    double progress,
    String iconPath,
    int backgroundColor,
    int progressBarColor,
    int iconBgColor,
  });
}

/// @nodoc
class __$$ProjectCardModelImplCopyWithImpl<$Res>
    extends _$ProjectCardModelCopyWithImpl<$Res, _$ProjectCardModelImpl>
    implements _$$ProjectCardModelImplCopyWith<$Res> {
  __$$ProjectCardModelImplCopyWithImpl(
    _$ProjectCardModelImpl _value,
    $Res Function(_$ProjectCardModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProjectCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? title = null,
    Object? progress = null,
    Object? iconPath = null,
    Object? backgroundColor = null,
    Object? progressBarColor = null,
    Object? iconBgColor = null,
  }) {
    return _then(
      _$ProjectCardModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as double,
        iconPath: null == iconPath
            ? _value.iconPath
            : iconPath // ignore: cast_nullable_to_non_nullable
                  as String,
        backgroundColor: null == backgroundColor
            ? _value.backgroundColor
            : backgroundColor // ignore: cast_nullable_to_non_nullable
                  as int,
        progressBarColor: null == progressBarColor
            ? _value.progressBarColor
            : progressBarColor // ignore: cast_nullable_to_non_nullable
                  as int,
        iconBgColor: null == iconBgColor
            ? _value.iconBgColor
            : iconBgColor // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProjectCardModelImpl extends _ProjectCardModel {
  const _$ProjectCardModelImpl({
    required this.id,
    required this.category,
    required this.title,
    required this.progress,
    required this.iconPath,
    this.backgroundColor = 0xFFEBF3FF,
    this.progressBarColor = 0xFF007AFF,
    this.iconBgColor = 0xFFFF2D55,
  }) : super._();

  factory _$ProjectCardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectCardModelImplFromJson(json);

  @override
  final String id;
  @override
  final String category;
  @override
  final String title;
  @override
  final double progress;
  @override
  final String iconPath;
  @override
  @JsonKey()
  final int backgroundColor;
  @override
  @JsonKey()
  final int progressBarColor;
  @override
  @JsonKey()
  final int iconBgColor;

  @override
  String toString() {
    return 'ProjectCardModel(id: $id, category: $category, title: $title, progress: $progress, iconPath: $iconPath, backgroundColor: $backgroundColor, progressBarColor: $progressBarColor, iconBgColor: $iconBgColor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectCardModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.iconPath, iconPath) ||
                other.iconPath == iconPath) &&
            (identical(other.backgroundColor, backgroundColor) ||
                other.backgroundColor == backgroundColor) &&
            (identical(other.progressBarColor, progressBarColor) ||
                other.progressBarColor == progressBarColor) &&
            (identical(other.iconBgColor, iconBgColor) ||
                other.iconBgColor == iconBgColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    category,
    title,
    progress,
    iconPath,
    backgroundColor,
    progressBarColor,
    iconBgColor,
  );

  /// Create a copy of ProjectCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectCardModelImplCopyWith<_$ProjectCardModelImpl> get copyWith =>
      __$$ProjectCardModelImplCopyWithImpl<_$ProjectCardModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectCardModelImplToJson(this);
  }
}

abstract class _ProjectCardModel extends ProjectCardModel {
  const factory _ProjectCardModel({
    required final String id,
    required final String category,
    required final String title,
    required final double progress,
    required final String iconPath,
    final int backgroundColor,
    final int progressBarColor,
    final int iconBgColor,
  }) = _$ProjectCardModelImpl;
  const _ProjectCardModel._() : super._();

  factory _ProjectCardModel.fromJson(Map<String, dynamic> json) =
      _$ProjectCardModelImpl.fromJson;

  @override
  String get id;
  @override
  String get category;
  @override
  String get title;
  @override
  double get progress;
  @override
  String get iconPath;
  @override
  int get backgroundColor;
  @override
  int get progressBarColor;
  @override
  int get iconBgColor;

  /// Create a copy of ProjectCardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectCardModelImplCopyWith<_$ProjectCardModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
