// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_edits_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LocalEditsEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(int id) resetOne,
    required TResult Function() resetAll,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(int id)? resetOne,
    TResult? Function()? resetAll,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(int id)? resetOne,
    TResult Function()? resetAll,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsLoad value) load,
    required TResult Function(LocalEditsResetOne value) resetOne,
    required TResult Function(LocalEditsResetAll value) resetAll,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsLoad value)? load,
    TResult? Function(LocalEditsResetOne value)? resetOne,
    TResult? Function(LocalEditsResetAll value)? resetAll,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsLoad value)? load,
    TResult Function(LocalEditsResetOne value)? resetOne,
    TResult Function(LocalEditsResetAll value)? resetAll,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalEditsEventCopyWith<$Res> {
  factory $LocalEditsEventCopyWith(
          LocalEditsEvent value, $Res Function(LocalEditsEvent) then) =
      _$LocalEditsEventCopyWithImpl<$Res, LocalEditsEvent>;
}

/// @nodoc
class _$LocalEditsEventCopyWithImpl<$Res, $Val extends LocalEditsEvent>
    implements $LocalEditsEventCopyWith<$Res> {
  _$LocalEditsEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LocalEditsLoadImplCopyWith<$Res> {
  factory _$$LocalEditsLoadImplCopyWith(_$LocalEditsLoadImpl value,
          $Res Function(_$LocalEditsLoadImpl) then) =
      __$$LocalEditsLoadImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LocalEditsLoadImplCopyWithImpl<$Res>
    extends _$LocalEditsEventCopyWithImpl<$Res, _$LocalEditsLoadImpl>
    implements _$$LocalEditsLoadImplCopyWith<$Res> {
  __$$LocalEditsLoadImplCopyWithImpl(
      _$LocalEditsLoadImpl _value, $Res Function(_$LocalEditsLoadImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LocalEditsLoadImpl implements LocalEditsLoad {
  const _$LocalEditsLoadImpl();

  @override
  String toString() {
    return 'LocalEditsEvent.load()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LocalEditsLoadImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(int id) resetOne,
    required TResult Function() resetAll,
  }) {
    return load();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(int id)? resetOne,
    TResult? Function()? resetAll,
  }) {
    return load?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(int id)? resetOne,
    TResult Function()? resetAll,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsLoad value) load,
    required TResult Function(LocalEditsResetOne value) resetOne,
    required TResult Function(LocalEditsResetAll value) resetAll,
  }) {
    return load(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsLoad value)? load,
    TResult? Function(LocalEditsResetOne value)? resetOne,
    TResult? Function(LocalEditsResetAll value)? resetAll,
  }) {
    return load?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsLoad value)? load,
    TResult Function(LocalEditsResetOne value)? resetOne,
    TResult Function(LocalEditsResetAll value)? resetAll,
    required TResult orElse(),
  }) {
    if (load != null) {
      return load(this);
    }
    return orElse();
  }
}

abstract class LocalEditsLoad implements LocalEditsEvent {
  const factory LocalEditsLoad() = _$LocalEditsLoadImpl;
}

/// @nodoc
abstract class _$$LocalEditsResetOneImplCopyWith<$Res> {
  factory _$$LocalEditsResetOneImplCopyWith(_$LocalEditsResetOneImpl value,
          $Res Function(_$LocalEditsResetOneImpl) then) =
      __$$LocalEditsResetOneImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$LocalEditsResetOneImplCopyWithImpl<$Res>
    extends _$LocalEditsEventCopyWithImpl<$Res, _$LocalEditsResetOneImpl>
    implements _$$LocalEditsResetOneImplCopyWith<$Res> {
  __$$LocalEditsResetOneImplCopyWithImpl(_$LocalEditsResetOneImpl _value,
      $Res Function(_$LocalEditsResetOneImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$LocalEditsResetOneImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$LocalEditsResetOneImpl implements LocalEditsResetOne {
  const _$LocalEditsResetOneImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'LocalEditsEvent.resetOne(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocalEditsResetOneImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalEditsResetOneImplCopyWith<_$LocalEditsResetOneImpl> get copyWith =>
      __$$LocalEditsResetOneImplCopyWithImpl<_$LocalEditsResetOneImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(int id) resetOne,
    required TResult Function() resetAll,
  }) {
    return resetOne(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(int id)? resetOne,
    TResult? Function()? resetAll,
  }) {
    return resetOne?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(int id)? resetOne,
    TResult Function()? resetAll,
    required TResult orElse(),
  }) {
    if (resetOne != null) {
      return resetOne(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsLoad value) load,
    required TResult Function(LocalEditsResetOne value) resetOne,
    required TResult Function(LocalEditsResetAll value) resetAll,
  }) {
    return resetOne(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsLoad value)? load,
    TResult? Function(LocalEditsResetOne value)? resetOne,
    TResult? Function(LocalEditsResetAll value)? resetAll,
  }) {
    return resetOne?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsLoad value)? load,
    TResult Function(LocalEditsResetOne value)? resetOne,
    TResult Function(LocalEditsResetAll value)? resetAll,
    required TResult orElse(),
  }) {
    if (resetOne != null) {
      return resetOne(this);
    }
    return orElse();
  }
}

abstract class LocalEditsResetOne implements LocalEditsEvent {
  const factory LocalEditsResetOne(final int id) = _$LocalEditsResetOneImpl;

  int get id;
  @JsonKey(ignore: true)
  _$$LocalEditsResetOneImplCopyWith<_$LocalEditsResetOneImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LocalEditsResetAllImplCopyWith<$Res> {
  factory _$$LocalEditsResetAllImplCopyWith(_$LocalEditsResetAllImpl value,
          $Res Function(_$LocalEditsResetAllImpl) then) =
      __$$LocalEditsResetAllImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LocalEditsResetAllImplCopyWithImpl<$Res>
    extends _$LocalEditsEventCopyWithImpl<$Res, _$LocalEditsResetAllImpl>
    implements _$$LocalEditsResetAllImplCopyWith<$Res> {
  __$$LocalEditsResetAllImplCopyWithImpl(_$LocalEditsResetAllImpl _value,
      $Res Function(_$LocalEditsResetAllImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LocalEditsResetAllImpl implements LocalEditsResetAll {
  const _$LocalEditsResetAllImpl();

  @override
  String toString() {
    return 'LocalEditsEvent.resetAll()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LocalEditsResetAllImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() load,
    required TResult Function(int id) resetOne,
    required TResult Function() resetAll,
  }) {
    return resetAll();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? load,
    TResult? Function(int id)? resetOne,
    TResult? Function()? resetAll,
  }) {
    return resetAll?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? load,
    TResult Function(int id)? resetOne,
    TResult Function()? resetAll,
    required TResult orElse(),
  }) {
    if (resetAll != null) {
      return resetAll();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LocalEditsLoad value) load,
    required TResult Function(LocalEditsResetOne value) resetOne,
    required TResult Function(LocalEditsResetAll value) resetAll,
  }) {
    return resetAll(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LocalEditsLoad value)? load,
    TResult? Function(LocalEditsResetOne value)? resetOne,
    TResult? Function(LocalEditsResetAll value)? resetAll,
  }) {
    return resetAll?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LocalEditsLoad value)? load,
    TResult Function(LocalEditsResetOne value)? resetOne,
    TResult Function(LocalEditsResetAll value)? resetAll,
    required TResult orElse(),
  }) {
    if (resetAll != null) {
      return resetAll(this);
    }
    return orElse();
  }
}

abstract class LocalEditsResetAll implements LocalEditsEvent {
  const factory LocalEditsResetAll() = _$LocalEditsResetAllImpl;
}
