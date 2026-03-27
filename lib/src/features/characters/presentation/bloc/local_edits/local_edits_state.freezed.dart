// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_edits_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LocalEditsState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Character> edits) loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Character> edits)? loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Character> edits)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsInitial value) initial,
    required TResult Function(LocalEditsLoading value) loading,
    required TResult Function(LocalEditsLoaded value) loaded,
    required TResult Function(LocalEditsError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsInitial value)? initial,
    TResult? Function(LocalEditsLoading value)? loading,
    TResult? Function(LocalEditsLoaded value)? loaded,
    TResult? Function(LocalEditsError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsInitial value)? initial,
    TResult Function(LocalEditsLoading value)? loading,
    TResult Function(LocalEditsLoaded value)? loaded,
    TResult Function(LocalEditsError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalEditsStateCopyWith<$Res> {
  factory $LocalEditsStateCopyWith(
          LocalEditsState value, $Res Function(LocalEditsState) then) =
      _$LocalEditsStateCopyWithImpl<$Res, LocalEditsState>;
}

/// @nodoc
class _$LocalEditsStateCopyWithImpl<$Res, $Val extends LocalEditsState>
    implements $LocalEditsStateCopyWith<$Res> {
  _$LocalEditsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LocalEditsInitialImplCopyWith<$Res> {
  factory _$$LocalEditsInitialImplCopyWith(_$LocalEditsInitialImpl value,
          $Res Function(_$LocalEditsInitialImpl) then) =
      __$$LocalEditsInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LocalEditsInitialImplCopyWithImpl<$Res>
    extends _$LocalEditsStateCopyWithImpl<$Res, _$LocalEditsInitialImpl>
    implements _$$LocalEditsInitialImplCopyWith<$Res> {
  __$$LocalEditsInitialImplCopyWithImpl(_$LocalEditsInitialImpl _value,
      $Res Function(_$LocalEditsInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LocalEditsInitialImpl implements LocalEditsInitial {
  const _$LocalEditsInitialImpl();

  @override
  String toString() {
    return 'LocalEditsState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LocalEditsInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Character> edits) loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Character> edits)? loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Character> edits)? loaded,
    TResult Function(String message)? error,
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
    required TResult Function(LocalEditsInitial value) initial,
    required TResult Function(LocalEditsLoading value) loading,
    required TResult Function(LocalEditsLoaded value) loaded,
    required TResult Function(LocalEditsError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsInitial value)? initial,
    TResult? Function(LocalEditsLoading value)? loading,
    TResult? Function(LocalEditsLoaded value)? loaded,
    TResult? Function(LocalEditsError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsInitial value)? initial,
    TResult Function(LocalEditsLoading value)? loading,
    TResult Function(LocalEditsLoaded value)? loaded,
    TResult Function(LocalEditsError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class LocalEditsInitial implements LocalEditsState {
  const factory LocalEditsInitial() = _$LocalEditsInitialImpl;
}

/// @nodoc
abstract class _$$LocalEditsLoadingImplCopyWith<$Res> {
  factory _$$LocalEditsLoadingImplCopyWith(_$LocalEditsLoadingImpl value,
          $Res Function(_$LocalEditsLoadingImpl) then) =
      __$$LocalEditsLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LocalEditsLoadingImplCopyWithImpl<$Res>
    extends _$LocalEditsStateCopyWithImpl<$Res, _$LocalEditsLoadingImpl>
    implements _$$LocalEditsLoadingImplCopyWith<$Res> {
  __$$LocalEditsLoadingImplCopyWithImpl(_$LocalEditsLoadingImpl _value,
      $Res Function(_$LocalEditsLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LocalEditsLoadingImpl implements LocalEditsLoading {
  const _$LocalEditsLoadingImpl();

  @override
  String toString() {
    return 'LocalEditsState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LocalEditsLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Character> edits) loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Character> edits)? loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Character> edits)? loaded,
    TResult Function(String message)? error,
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
    required TResult Function(LocalEditsInitial value) initial,
    required TResult Function(LocalEditsLoading value) loading,
    required TResult Function(LocalEditsLoaded value) loaded,
    required TResult Function(LocalEditsError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsInitial value)? initial,
    TResult? Function(LocalEditsLoading value)? loading,
    TResult? Function(LocalEditsLoaded value)? loaded,
    TResult? Function(LocalEditsError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsInitial value)? initial,
    TResult Function(LocalEditsLoading value)? loading,
    TResult Function(LocalEditsLoaded value)? loaded,
    TResult Function(LocalEditsError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class LocalEditsLoading implements LocalEditsState {
  const factory LocalEditsLoading() = _$LocalEditsLoadingImpl;
}

/// @nodoc
abstract class _$$LocalEditsLoadedImplCopyWith<$Res> {
  factory _$$LocalEditsLoadedImplCopyWith(_$LocalEditsLoadedImpl value,
          $Res Function(_$LocalEditsLoadedImpl) then) =
      __$$LocalEditsLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<Character> edits});
}

/// @nodoc
class __$$LocalEditsLoadedImplCopyWithImpl<$Res>
    extends _$LocalEditsStateCopyWithImpl<$Res, _$LocalEditsLoadedImpl>
    implements _$$LocalEditsLoadedImplCopyWith<$Res> {
  __$$LocalEditsLoadedImplCopyWithImpl(_$LocalEditsLoadedImpl _value,
      $Res Function(_$LocalEditsLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? edits = null,
  }) {
    return _then(_$LocalEditsLoadedImpl(
      null == edits
          ? _value._edits
          : edits // ignore: cast_nullable_to_non_nullable
              as List<Character>,
    ));
  }
}

/// @nodoc

class _$LocalEditsLoadedImpl implements LocalEditsLoaded {
  const _$LocalEditsLoadedImpl(final List<Character> edits) : _edits = edits;

  final List<Character> _edits;
  @override
  List<Character> get edits {
    if (_edits is EqualUnmodifiableListView) return _edits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_edits);
  }

  @override
  String toString() {
    return 'LocalEditsState.loaded(edits: $edits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalEditsLoadedImpl &&
            const DeepCollectionEquality().equals(other._edits, _edits));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_edits));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalEditsLoadedImplCopyWith<_$LocalEditsLoadedImpl> get copyWith =>
      __$$LocalEditsLoadedImplCopyWithImpl<_$LocalEditsLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Character> edits) loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(edits);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Character> edits)? loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(edits);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Character> edits)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(edits);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsInitial value) initial,
    required TResult Function(LocalEditsLoading value) loading,
    required TResult Function(LocalEditsLoaded value) loaded,
    required TResult Function(LocalEditsError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsInitial value)? initial,
    TResult? Function(LocalEditsLoading value)? loading,
    TResult? Function(LocalEditsLoaded value)? loaded,
    TResult? Function(LocalEditsError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsInitial value)? initial,
    TResult Function(LocalEditsLoading value)? loading,
    TResult Function(LocalEditsLoaded value)? loaded,
    TResult Function(LocalEditsError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class LocalEditsLoaded implements LocalEditsState {
  const factory LocalEditsLoaded(final List<Character> edits) =
      _$LocalEditsLoadedImpl;

  List<Character> get edits;
  @JsonKey(ignore: true)
  _$$LocalEditsLoadedImplCopyWith<_$LocalEditsLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LocalEditsErrorImplCopyWith<$Res> {
  factory _$$LocalEditsErrorImplCopyWith(_$LocalEditsErrorImpl value,
          $Res Function(_$LocalEditsErrorImpl) then) =
      __$$LocalEditsErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$LocalEditsErrorImplCopyWithImpl<$Res>
    extends _$LocalEditsStateCopyWithImpl<$Res, _$LocalEditsErrorImpl>
    implements _$$LocalEditsErrorImplCopyWith<$Res> {
  __$$LocalEditsErrorImplCopyWithImpl(
      _$LocalEditsErrorImpl _value, $Res Function(_$LocalEditsErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$LocalEditsErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LocalEditsErrorImpl implements LocalEditsError {
  const _$LocalEditsErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'LocalEditsState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalEditsErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalEditsErrorImplCopyWith<_$LocalEditsErrorImpl> get copyWith =>
      __$$LocalEditsErrorImplCopyWithImpl<_$LocalEditsErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<Character> edits) loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<Character> edits)? loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<Character> edits)? loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsInitial value) initial,
    required TResult Function(LocalEditsLoading value) loading,
    required TResult Function(LocalEditsLoaded value) loaded,
    required TResult Function(LocalEditsError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsInitial value)? initial,
    TResult? Function(LocalEditsLoading value)? loading,
    TResult? Function(LocalEditsLoaded value)? loaded,
    TResult? Function(LocalEditsError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsInitial value)? initial,
    TResult Function(LocalEditsLoading value)? loading,
    TResult Function(LocalEditsLoaded value)? loaded,
    TResult Function(LocalEditsError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class LocalEditsError implements LocalEditsState {
  const factory LocalEditsError(final String message) = _$LocalEditsErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$LocalEditsErrorImplCopyWith<_$LocalEditsErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
