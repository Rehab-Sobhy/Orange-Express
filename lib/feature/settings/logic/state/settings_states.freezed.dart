// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SettingsStates<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(T data) success,
    required TResult Function(String error) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(T data)? success,
    TResult? Function(String error)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(T data)? success,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SettingsStatesLoading<T> value) loading,
    required TResult Function(SettingsStatesSuccess<T> value) success,
    required TResult Function(SettingsStatesError<T> value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SettingsStatesLoading<T> value)? loading,
    TResult? Function(SettingsStatesSuccess<T> value)? success,
    TResult? Function(SettingsStatesError<T> value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SettingsStatesLoading<T> value)? loading,
    TResult Function(SettingsStatesSuccess<T> value)? success,
    TResult Function(SettingsStatesError<T> value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettingsStatesCopyWith<T, $Res> {
  factory $SettingsStatesCopyWith(
          SettingsStates<T> value, $Res Function(SettingsStates<T>) then) =
      _$SettingsStatesCopyWithImpl<T, $Res, SettingsStates<T>>;
}

/// @nodoc
class _$SettingsStatesCopyWithImpl<T, $Res, $Val extends SettingsStates<T>>
    implements $SettingsStatesCopyWith<T, $Res> {
  _$SettingsStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<T, $Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl<T> value, $Res Function(_$InitialImpl<T>) then) =
      __$$InitialImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<T, $Res>
    extends _$SettingsStatesCopyWithImpl<T, $Res, _$InitialImpl<T>>
    implements _$$InitialImplCopyWith<T, $Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl<T> _value, $Res Function(_$InitialImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl<T> implements _Initial<T> {
  const _$InitialImpl();

  @override
  String toString() {
    return 'SettingsStates<$T>.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(T data) success,
    required TResult Function(String error) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(T data)? success,
    TResult? Function(String error)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(T data)? success,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SettingsStatesLoading<T> value) loading,
    required TResult Function(SettingsStatesSuccess<T> value) success,
    required TResult Function(SettingsStatesError<T> value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SettingsStatesLoading<T> value)? loading,
    TResult? Function(SettingsStatesSuccess<T> value)? success,
    TResult? Function(SettingsStatesError<T> value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SettingsStatesLoading<T> value)? loading,
    TResult Function(SettingsStatesSuccess<T> value)? success,
    TResult Function(SettingsStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial<T> implements SettingsStates<T> {
  const factory _Initial() = _$InitialImpl<T>;
}

/// @nodoc
abstract class _$$SettingsStatesLoadingImplCopyWith<T, $Res> {
  factory _$$SettingsStatesLoadingImplCopyWith(
          _$SettingsStatesLoadingImpl<T> value,
          $Res Function(_$SettingsStatesLoadingImpl<T>) then) =
      __$$SettingsStatesLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$SettingsStatesLoadingImplCopyWithImpl<T, $Res>
    extends _$SettingsStatesCopyWithImpl<T, $Res,
        _$SettingsStatesLoadingImpl<T>>
    implements _$$SettingsStatesLoadingImplCopyWith<T, $Res> {
  __$$SettingsStatesLoadingImplCopyWithImpl(
      _$SettingsStatesLoadingImpl<T> _value,
      $Res Function(_$SettingsStatesLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SettingsStatesLoadingImpl<T> implements SettingsStatesLoading<T> {
  const _$SettingsStatesLoadingImpl();

  @override
  String toString() {
    return 'SettingsStates<$T>.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsStatesLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(T data) success,
    required TResult Function(String error) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(T data)? success,
    TResult? Function(String error)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(T data)? success,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SettingsStatesLoading<T> value) loading,
    required TResult Function(SettingsStatesSuccess<T> value) success,
    required TResult Function(SettingsStatesError<T> value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SettingsStatesLoading<T> value)? loading,
    TResult? Function(SettingsStatesSuccess<T> value)? success,
    TResult? Function(SettingsStatesError<T> value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SettingsStatesLoading<T> value)? loading,
    TResult Function(SettingsStatesSuccess<T> value)? success,
    TResult Function(SettingsStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class SettingsStatesLoading<T> implements SettingsStates<T> {
  const factory SettingsStatesLoading() = _$SettingsStatesLoadingImpl<T>;
}

/// @nodoc
abstract class _$$SettingsStatesSuccessImplCopyWith<T, $Res> {
  factory _$$SettingsStatesSuccessImplCopyWith(
          _$SettingsStatesSuccessImpl<T> value,
          $Res Function(_$SettingsStatesSuccessImpl<T>) then) =
      __$$SettingsStatesSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({T data});
}

/// @nodoc
class __$$SettingsStatesSuccessImplCopyWithImpl<T, $Res>
    extends _$SettingsStatesCopyWithImpl<T, $Res,
        _$SettingsStatesSuccessImpl<T>>
    implements _$$SettingsStatesSuccessImplCopyWith<T, $Res> {
  __$$SettingsStatesSuccessImplCopyWithImpl(
      _$SettingsStatesSuccessImpl<T> _value,
      $Res Function(_$SettingsStatesSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$SettingsStatesSuccessImpl<T>(
      freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$SettingsStatesSuccessImpl<T> implements SettingsStatesSuccess<T> {
  const _$SettingsStatesSuccessImpl(this.data);

  @override
  final T data;

  @override
  String toString() {
    return 'SettingsStates<$T>.success(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsStatesSuccessImpl<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingsStatesSuccessImplCopyWith<T, _$SettingsStatesSuccessImpl<T>>
      get copyWith => __$$SettingsStatesSuccessImplCopyWithImpl<T,
          _$SettingsStatesSuccessImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(T data) success,
    required TResult Function(String error) error,
  }) {
    return success(data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(T data)? success,
    TResult? Function(String error)? error,
  }) {
    return success?.call(data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(T data)? success,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SettingsStatesLoading<T> value) loading,
    required TResult Function(SettingsStatesSuccess<T> value) success,
    required TResult Function(SettingsStatesError<T> value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SettingsStatesLoading<T> value)? loading,
    TResult? Function(SettingsStatesSuccess<T> value)? success,
    TResult? Function(SettingsStatesError<T> value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SettingsStatesLoading<T> value)? loading,
    TResult Function(SettingsStatesSuccess<T> value)? success,
    TResult Function(SettingsStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class SettingsStatesSuccess<T> implements SettingsStates<T> {
  const factory SettingsStatesSuccess(final T data) =
      _$SettingsStatesSuccessImpl<T>;

  T get data;

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettingsStatesSuccessImplCopyWith<T, _$SettingsStatesSuccessImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SettingsStatesErrorImplCopyWith<T, $Res> {
  factory _$$SettingsStatesErrorImplCopyWith(_$SettingsStatesErrorImpl<T> value,
          $Res Function(_$SettingsStatesErrorImpl<T>) then) =
      __$$SettingsStatesErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$$SettingsStatesErrorImplCopyWithImpl<T, $Res>
    extends _$SettingsStatesCopyWithImpl<T, $Res, _$SettingsStatesErrorImpl<T>>
    implements _$$SettingsStatesErrorImplCopyWith<T, $Res> {
  __$$SettingsStatesErrorImplCopyWithImpl(_$SettingsStatesErrorImpl<T> _value,
      $Res Function(_$SettingsStatesErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
  }) {
    return _then(_$SettingsStatesErrorImpl<T>(
      error: null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SettingsStatesErrorImpl<T> implements SettingsStatesError<T> {
  const _$SettingsStatesErrorImpl({required this.error});

  @override
  final String error;

  @override
  String toString() {
    return 'SettingsStates<$T>.error(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsStatesErrorImpl<T> &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingsStatesErrorImplCopyWith<T, _$SettingsStatesErrorImpl<T>>
      get copyWith => __$$SettingsStatesErrorImplCopyWithImpl<T,
          _$SettingsStatesErrorImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(T data) success,
    required TResult Function(String error) error,
  }) {
    return error(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(T data)? success,
    TResult? Function(String error)? error,
  }) {
    return error?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(T data)? success,
    TResult Function(String error)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial<T> value) initial,
    required TResult Function(SettingsStatesLoading<T> value) loading,
    required TResult Function(SettingsStatesSuccess<T> value) success,
    required TResult Function(SettingsStatesError<T> value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(SettingsStatesLoading<T> value)? loading,
    TResult? Function(SettingsStatesSuccess<T> value)? success,
    TResult? Function(SettingsStatesError<T> value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(SettingsStatesLoading<T> value)? loading,
    TResult Function(SettingsStatesSuccess<T> value)? success,
    TResult Function(SettingsStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class SettingsStatesError<T> implements SettingsStates<T> {
  const factory SettingsStatesError({required final String error}) =
      _$SettingsStatesErrorImpl<T>;

  String get error;

  /// Create a copy of SettingsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettingsStatesErrorImplCopyWith<T, _$SettingsStatesErrorImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}
