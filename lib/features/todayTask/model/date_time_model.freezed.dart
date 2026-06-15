// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'date_time_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DateTimeModel _$DateTimeModelFromJson(Map<String, dynamic> json) {
  return _DateTimeModel.fromJson(json);
}

/// @nodoc
mixin _$DateTimeModel {
  String get id => throw _privateConstructorUsedError;
  String get month => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String get day => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;

  /// Serializes this DateTimeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DateTimeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DateTimeModelCopyWith<DateTimeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DateTimeModelCopyWith<$Res> {
  factory $DateTimeModelCopyWith(
    DateTimeModel value,
    $Res Function(DateTimeModel) then,
  ) = _$DateTimeModelCopyWithImpl<$Res, DateTimeModel>;
  @useResult
  $Res call({
    String id,
    String month,
    String date,
    String day,
    bool isSelected,
  });
}

/// @nodoc
class _$DateTimeModelCopyWithImpl<$Res, $Val extends DateTimeModel>
    implements $DateTimeModelCopyWith<$Res> {
  _$DateTimeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DateTimeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? month = null,
    Object? date = null,
    Object? day = null,
    Object? isSelected = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            day: null == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String,
            isSelected: null == isSelected
                ? _value.isSelected
                : isSelected // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DateTimeModelImplCopyWith<$Res>
    implements $DateTimeModelCopyWith<$Res> {
  factory _$$DateTimeModelImplCopyWith(
    _$DateTimeModelImpl value,
    $Res Function(_$DateTimeModelImpl) then,
  ) = __$$DateTimeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String month,
    String date,
    String day,
    bool isSelected,
  });
}

/// @nodoc
class __$$DateTimeModelImplCopyWithImpl<$Res>
    extends _$DateTimeModelCopyWithImpl<$Res, _$DateTimeModelImpl>
    implements _$$DateTimeModelImplCopyWith<$Res> {
  __$$DateTimeModelImplCopyWithImpl(
    _$DateTimeModelImpl _value,
    $Res Function(_$DateTimeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DateTimeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? month = null,
    Object? date = null,
    Object? day = null,
    Object? isSelected = null,
  }) {
    return _then(
      _$DateTimeModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        day: null == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String,
        isSelected: null == isSelected
            ? _value.isSelected
            : isSelected // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DateTimeModelImpl implements _DateTimeModel {
  const _$DateTimeModelImpl({
    required this.id,
    required this.month,
    required this.date,
    required this.day,
    this.isSelected = false,
  });

  factory _$DateTimeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DateTimeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String month;
  @override
  final String date;
  @override
  final String day;
  @override
  @JsonKey()
  final bool isSelected;

  @override
  String toString() {
    return 'DateTimeModel(id: $id, month: $month, date: $date, day: $day, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DateTimeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, month, date, day, isSelected);

  /// Create a copy of DateTimeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DateTimeModelImplCopyWith<_$DateTimeModelImpl> get copyWith =>
      __$$DateTimeModelImplCopyWithImpl<_$DateTimeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DateTimeModelImplToJson(this);
  }
}

abstract class _DateTimeModel implements DateTimeModel {
  const factory _DateTimeModel({
    required final String id,
    required final String month,
    required final String date,
    required final String day,
    final bool isSelected,
  }) = _$DateTimeModelImpl;

  factory _DateTimeModel.fromJson(Map<String, dynamic> json) =
      _$DateTimeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get month;
  @override
  String get date;
  @override
  String get day;
  @override
  bool get isSelected;

  /// Create a copy of DateTimeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DateTimeModelImplCopyWith<_$DateTimeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
