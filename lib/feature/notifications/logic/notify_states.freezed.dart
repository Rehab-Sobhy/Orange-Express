// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notify_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NotifyStates<T> {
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
    required TResult Function(NotifyStatesLoading<T> value) loading,
    required TResult Function(NotifyStatesSuccess<T> value) success,
    required TResult Function(NotifyStatesError<T> value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(NotifyStatesLoading<T> value)? loading,
    TResult? Function(NotifyStatesSuccess<T> value)? success,
    TResult? Function(NotifyStatesError<T> value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(NotifyStatesLoading<T> value)? loading,
    TResult Function(NotifyStatesSuccess<T> value)? success,
    TResult Function(NotifyStatesError<T> value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotifyStatesCopyWith<T, $Res> {
  factory $NotifyStatesCopyWith(
          NotifyStates<T> value, $Res Function(NotifyStates<T>) then) =
      _$NotifyStatesCopyWithImpl<T, $Res, NotifyStates<T>>;
}

/// @nodoc
class _$NotifyStatesCopyWithImpl<T, $Res, $Val extends NotifyStates<T>>
    implements $NotifyStatesCopyWith<T, $Res> {
  _$NotifyStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotifyStates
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
    extends _$NotifyStatesCopyWithImpl<T, $Res, _$InitialImpl<T>>
    implements _$$InitialImplCopyWith<T, $Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl<T> _value, $Res Function(_$InitialImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl<T> implements _Initial<T> {
  const _$InitialImpl();

  @override
  String toString() {
    return 'NotifyStates<$T>.initial()';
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
    required TResult Function(NotifyStatesLoading<T> value) loading,
    required TResult Function(NotifyStatesSuccess<T> value) success,
    required TResult Function(NotifyStatesError<T> value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(NotifyStatesLoading<T> value)? loading,
    TResult? Function(NotifyStatesSuccess<T> value)? success,
    TResult? Function(NotifyStatesError<T> value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(NotifyStatesLoading<T> value)? loading,
    TResult Function(NotifyStatesSuccess<T> value)? success,
    TResult Function(NotifyStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial<T> implements NotifyStates<T> {
  const factory _Initial() = _$InitialImpl<T>;
}

/// @nodoc
abstract class _$$NotifyStatesLoadingImplCopyWith<T, $Res> {
  factory _$$NotifyStatesLoadingImplCopyWith(_$NotifyStatesLoadingImpl<T> value,
          $Res Function(_$NotifyStatesLoadingImpl<T>) then) =
      __$$NotifyStatesLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$NotifyStatesLoadingImplCopyWithImpl<T, $Res>
    extends _$NotifyStatesCopyWithImpl<T, $Res, _$NotifyStatesLoadingImpl<T>>
    implements _$$NotifyStatesLoadingImplCopyWith<T, $Res> {
  __$$NotifyStatesLoadingImplCopyWithImpl(_$NotifyStatesLoadingImpl<T> _value,
      $Res Function(_$NotifyStatesLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NotifyStatesLoadingImpl<T> implements NotifyStatesLoading<T> {
  const _$NotifyStatesLoadingImpl();

  @override
  String toString() {
    return 'NotifyStates<$T>.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotifyStatesLoadingImpl<T>);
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
    required TResult Function(NotifyStatesLoading<T> value) loading,
    required TResult Function(NotifyStatesSuccess<T> value) success,
    required TResult Function(NotifyStatesError<T> value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(NotifyStatesLoading<T> value)? loading,
    TResult? Function(NotifyStatesSuccess<T> value)? success,
    TResult? Function(NotifyStatesError<T> value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(NotifyStatesLoading<T> value)? loading,
    TResult Function(NotifyStatesSuccess<T> value)? success,
    TResult Function(NotifyStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class NotifyStatesLoading<T> implements NotifyStates<T> {
  const factory NotifyStatesLoading() = _$NotifyStatesLoadingImpl<T>;
}

/// @nodoc
abstract class _$$NotifyStatesSuccessImplCopyWith<T, $Res> {
  factory _$$NotifyStatesSuccessImplCopyWith(_$NotifyStatesSuccessImpl<T> value,
          $Res Function(_$NotifyStatesSuccessImpl<T>) then) =
      __$$NotifyStatesSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({T data});
}

/// @nodoc
class __$$NotifyStatesSuccessImplCopyWithImpl<T, $Res>
    extends _$NotifyStatesCopyWithImpl<T, $Res, _$NotifyStatesSuccessImpl<T>>
    implements _$$NotifyStatesSuccessImplCopyWith<T, $Res> {
  __$$NotifyStatesSuccessImplCopyWithImpl(_$NotifyStatesSuccessImpl<T> _value,
      $Res Function(_$NotifyStatesSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$NotifyStatesSuccessImpl<T>(
      freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc

class _$NotifyStatesSuccessImpl<T> implements NotifyStatesSuccess<T> {
  const _$NotifyStatesSuccessImpl(this.data);

  @override
  final T data;

  @override
  String toString() {
    return 'NotifyStates<$T>.success(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotifyStatesSuccessImpl<T> &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(data));

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotifyStatesSuccessImplCopyWith<T, _$NotifyStatesSuccessImpl<T>>
      get copyWith => __$$NotifyStatesSuccessImplCopyWithImpl<T,
          _$NotifyStatesSuccessImpl<T>>(this, _$identity);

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
    required TResult Function(NotifyStatesLoading<T> value) loading,
    required TResult Function(NotifyStatesSuccess<T> value) success,
    required TResult Function(NotifyStatesError<T> value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(NotifyStatesLoading<T> value)? loading,
    TResult? Function(NotifyStatesSuccess<T> value)? success,
    TResult? Function(NotifyStatesError<T> value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(NotifyStatesLoading<T> value)? loading,
    TResult Function(NotifyStatesSuccess<T> value)? success,
    TResult Function(NotifyStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class NotifyStatesSuccess<T> implements NotifyStates<T> {
  const factory NotifyStatesSuccess(final T data) =
      _$NotifyStatesSuccessImpl<T>;

  T get data;

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotifyStatesSuccessImplCopyWith<T, _$NotifyStatesSuccessImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NotifyStatesErrorImplCopyWith<T, $Res> {
  factory _$$NotifyStatesErrorImplCopyWith(_$NotifyStatesErrorImpl<T> value,
          $Res Function(_$NotifyStatesErrorImpl<T>) then) =
      __$$NotifyStatesErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$$NotifyStatesErrorImplCopyWithImpl<T, $Res>
    extends _$NotifyStatesCopyWithImpl<T, $Res, _$NotifyStatesErrorImpl<T>>
    implements _$$NotifyStatesErrorImplCopyWith<T, $Res> {
  __$$NotifyStatesErrorImplCopyWithImpl(_$NotifyStatesErrorImpl<T> _value,
      $Res Function(_$NotifyStatesErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
  }) {
    return _then(_$NotifyStatesErrorImpl<T>(
      error: null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$NotifyStatesErrorImpl<T> implements NotifyStatesError<T> {
  const _$NotifyStatesErrorImpl({required this.error});

  @override
  final String error;

  @override
  String toString() {
    return 'NotifyStates<$T>.error(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotifyStatesErrorImpl<T> &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotifyStatesErrorImplCopyWith<T, _$NotifyStatesErrorImpl<T>>
      get copyWith =>
          __$$NotifyStatesErrorImplCopyWithImpl<T, _$NotifyStatesErrorImpl<T>>(
              this, _$identity);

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
    required TResult Function(NotifyStatesLoading<T> value) loading,
    required TResult Function(NotifyStatesSuccess<T> value) success,
    required TResult Function(NotifyStatesError<T> value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial<T> value)? initial,
    TResult? Function(NotifyStatesLoading<T> value)? loading,
    TResult? Function(NotifyStatesSuccess<T> value)? success,
    TResult? Function(NotifyStatesError<T> value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial<T> value)? initial,
    TResult Function(NotifyStatesLoading<T> value)? loading,
    TResult Function(NotifyStatesSuccess<T> value)? success,
    TResult Function(NotifyStatesError<T> value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class NotifyStatesError<T> implements NotifyStates<T> {
  const factory NotifyStatesError({required final String error}) =
      _$NotifyStatesErrorImpl<T>;

  String get error;

  /// Create a copy of NotifyStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotifyStatesErrorImplCopyWith<T, _$NotifyStatesErrorImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}
