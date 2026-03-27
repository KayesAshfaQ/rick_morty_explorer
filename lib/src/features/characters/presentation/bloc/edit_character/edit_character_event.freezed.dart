// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_character_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EditCharacterEvent {
  Character get character => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Character character) submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Character character)? submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Character character)? submitted,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EditCharacterSubmitted value) submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EditCharacterSubmitted value)? submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EditCharacterSubmitted value)? submitted,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EditCharacterEventCopyWith<EditCharacterEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditCharacterEventCopyWith<$Res> {
  factory $EditCharacterEventCopyWith(
          EditCharacterEvent value, $Res Function(EditCharacterEvent) then) =
      _$EditCharacterEventCopyWithImpl<$Res, EditCharacterEvent>;
  @useResult
  $Res call({Character character});
}

/// @nodoc
class _$EditCharacterEventCopyWithImpl<$Res, $Val extends EditCharacterEvent>
    implements $EditCharacterEventCopyWith<$Res> {
  _$EditCharacterEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? character = null,
  }) {
    return _then(_value.copyWith(
      character: null == character
          ? _value.character
          : character // ignore: cast_nullable_to_non_nullable
              as Character,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EditCharacterSubmittedImplCopyWith<$Res>
    implements $EditCharacterEventCopyWith<$Res> {
  factory _$$EditCharacterSubmittedImplCopyWith(
          _$EditCharacterSubmittedImpl value,
          $Res Function(_$EditCharacterSubmittedImpl) then) =
      __$$EditCharacterSubmittedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Character character});
}

/// @nodoc
class __$$EditCharacterSubmittedImplCopyWithImpl<$Res>
    extends _$EditCharacterEventCopyWithImpl<$Res, _$EditCharacterSubmittedImpl>
    implements _$$EditCharacterSubmittedImplCopyWith<$Res> {
  __$$EditCharacterSubmittedImplCopyWithImpl(
      _$EditCharacterSubmittedImpl _value,
      $Res Function(_$EditCharacterSubmittedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? character = null,
  }) {
    return _then(_$EditCharacterSubmittedImpl(
      null == character
          ? _value.character
          : character // ignore: cast_nullable_to_non_nullable
              as Character,
    ));
  }
}

/// @nodoc

class _$EditCharacterSubmittedImpl implements EditCharacterSubmitted {
  const _$EditCharacterSubmittedImpl(this.character);

  @override
  final Character character;

  @override
  String toString() {
    return 'EditCharacterEvent.submitted(character: $character)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditCharacterSubmittedImpl &&
            (identical(other.character, character) ||
                other.character == character));
  }

  @override
  int get hashCode => Object.hash(runtimeType, character);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditCharacterSubmittedImplCopyWith<_$EditCharacterSubmittedImpl>
      get copyWith => __$$EditCharacterSubmittedImplCopyWithImpl<
          _$EditCharacterSubmittedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Character character) submitted,
  }) {
    return submitted(character);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Character character)? submitted,
  }) {
    return submitted?.call(character);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Character character)? submitted,
    required TResult orElse(),
  }) {
    if (submitted != null) {
      return submitted(character);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EditCharacterSubmitted value) submitted,
  }) {
    return submitted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EditCharacterSubmitted value)? submitted,
  }) {
    return submitted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EditCharacterSubmitted value)? submitted,
    required TResult orElse(),
  }) {
    if (submitted != null) {
      return submitted(this);
    }
    return orElse();
  }
}

abstract class EditCharacterSubmitted implements EditCharacterEvent {
  const factory EditCharacterSubmitted(final Character character) =
      _$EditCharacterSubmittedImpl;

  @override
  Character get character;
  @override
  @JsonKey(ignore: true)
  _$$EditCharacterSubmittedImplCopyWith<_$EditCharacterSubmittedImpl>
      get copyWith => throw _privateConstructorUsedError;
}
