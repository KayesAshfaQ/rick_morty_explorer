// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CharacterListEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchInitialCharacters,
    required TResult Function() fetchNextPage,
    required TResult Function() refreshCharacters,
    required TResult Function(int id) refreshCharacter,
    required TResult Function(Character character) characterUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchInitialCharacters,
    TResult? Function()? fetchNextPage,
    TResult? Function()? refreshCharacters,
    TResult? Function(int id)? refreshCharacter,
    TResult? Function(Character character)? characterUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchInitialCharacters,
    TResult Function()? fetchNextPage,
    TResult Function()? refreshCharacters,
    TResult Function(int id)? refreshCharacter,
    TResult Function(Character character)? characterUpdated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchInitialCharacters value)
        fetchInitialCharacters,
    required TResult Function(FetchNextPage value) fetchNextPage,
    required TResult Function(RefreshCharacters value) refreshCharacters,
    required TResult Function(RefreshCharacter value) refreshCharacter,
    required TResult Function(CharacterUpdated value) characterUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult? Function(FetchNextPage value)? fetchNextPage,
    TResult? Function(RefreshCharacters value)? refreshCharacters,
    TResult? Function(RefreshCharacter value)? refreshCharacter,
    TResult? Function(CharacterUpdated value)? characterUpdated,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult Function(FetchNextPage value)? fetchNextPage,
    TResult Function(RefreshCharacters value)? refreshCharacters,
    TResult Function(RefreshCharacter value)? refreshCharacter,
    TResult Function(CharacterUpdated value)? characterUpdated,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CharacterListEventCopyWith<$Res> {
  factory $CharacterListEventCopyWith(
          CharacterListEvent value, $Res Function(CharacterListEvent) then) =
      _$CharacterListEventCopyWithImpl<$Res, CharacterListEvent>;
}

/// @nodoc
class _$CharacterListEventCopyWithImpl<$Res, $Val extends CharacterListEvent>
    implements $CharacterListEventCopyWith<$Res> {
  _$CharacterListEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$FetchInitialCharactersImplCopyWith<$Res> {
  factory _$$FetchInitialCharactersImplCopyWith(
          _$FetchInitialCharactersImpl value,
          $Res Function(_$FetchInitialCharactersImpl) then) =
      __$$FetchInitialCharactersImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchInitialCharactersImplCopyWithImpl<$Res>
    extends _$CharacterListEventCopyWithImpl<$Res, _$FetchInitialCharactersImpl>
    implements _$$FetchInitialCharactersImplCopyWith<$Res> {
  __$$FetchInitialCharactersImplCopyWithImpl(
      _$FetchInitialCharactersImpl _value,
      $Res Function(_$FetchInitialCharactersImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$FetchInitialCharactersImpl implements FetchInitialCharacters {
  const _$FetchInitialCharactersImpl();

  @override
  String toString() {
    return 'CharacterListEvent.fetchInitialCharacters()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchInitialCharactersImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchInitialCharacters,
    required TResult Function() fetchNextPage,
    required TResult Function() refreshCharacters,
    required TResult Function(int id) refreshCharacter,
    required TResult Function(Character character) characterUpdated,
  }) {
    return fetchInitialCharacters();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchInitialCharacters,
    TResult? Function()? fetchNextPage,
    TResult? Function()? refreshCharacters,
    TResult? Function(int id)? refreshCharacter,
    TResult? Function(Character character)? characterUpdated,
  }) {
    return fetchInitialCharacters?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchInitialCharacters,
    TResult Function()? fetchNextPage,
    TResult Function()? refreshCharacters,
    TResult Function(int id)? refreshCharacter,
    TResult Function(Character character)? characterUpdated,
    required TResult orElse(),
  }) {
    if (fetchInitialCharacters != null) {
      return fetchInitialCharacters();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchInitialCharacters value)
        fetchInitialCharacters,
    required TResult Function(FetchNextPage value) fetchNextPage,
    required TResult Function(RefreshCharacters value) refreshCharacters,
    required TResult Function(RefreshCharacter value) refreshCharacter,
    required TResult Function(CharacterUpdated value) characterUpdated,
  }) {
    return fetchInitialCharacters(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult? Function(FetchNextPage value)? fetchNextPage,
    TResult? Function(RefreshCharacters value)? refreshCharacters,
    TResult? Function(RefreshCharacter value)? refreshCharacter,
    TResult? Function(CharacterUpdated value)? characterUpdated,
  }) {
    return fetchInitialCharacters?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult Function(FetchNextPage value)? fetchNextPage,
    TResult Function(RefreshCharacters value)? refreshCharacters,
    TResult Function(RefreshCharacter value)? refreshCharacter,
    TResult Function(CharacterUpdated value)? characterUpdated,
    required TResult orElse(),
  }) {
    if (fetchInitialCharacters != null) {
      return fetchInitialCharacters(this);
    }
    return orElse();
  }
}

abstract class FetchInitialCharacters implements CharacterListEvent {
  const factory FetchInitialCharacters() = _$FetchInitialCharactersImpl;
}

/// @nodoc
abstract class _$$FetchNextPageImplCopyWith<$Res> {
  factory _$$FetchNextPageImplCopyWith(
          _$FetchNextPageImpl value, $Res Function(_$FetchNextPageImpl) then) =
      __$$FetchNextPageImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchNextPageImplCopyWithImpl<$Res>
    extends _$CharacterListEventCopyWithImpl<$Res, _$FetchNextPageImpl>
    implements _$$FetchNextPageImplCopyWith<$Res> {
  __$$FetchNextPageImplCopyWithImpl(
      _$FetchNextPageImpl _value, $Res Function(_$FetchNextPageImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$FetchNextPageImpl implements FetchNextPage {
  const _$FetchNextPageImpl();

  @override
  String toString() {
    return 'CharacterListEvent.fetchNextPage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FetchNextPageImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchInitialCharacters,
    required TResult Function() fetchNextPage,
    required TResult Function() refreshCharacters,
    required TResult Function(int id) refreshCharacter,
    required TResult Function(Character character) characterUpdated,
  }) {
    return fetchNextPage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchInitialCharacters,
    TResult? Function()? fetchNextPage,
    TResult? Function()? refreshCharacters,
    TResult? Function(int id)? refreshCharacter,
    TResult? Function(Character character)? characterUpdated,
  }) {
    return fetchNextPage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchInitialCharacters,
    TResult Function()? fetchNextPage,
    TResult Function()? refreshCharacters,
    TResult Function(int id)? refreshCharacter,
    TResult Function(Character character)? characterUpdated,
    required TResult orElse(),
  }) {
    if (fetchNextPage != null) {
      return fetchNextPage();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchInitialCharacters value)
        fetchInitialCharacters,
    required TResult Function(FetchNextPage value) fetchNextPage,
    required TResult Function(RefreshCharacters value) refreshCharacters,
    required TResult Function(RefreshCharacter value) refreshCharacter,
    required TResult Function(CharacterUpdated value) characterUpdated,
  }) {
    return fetchNextPage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult? Function(FetchNextPage value)? fetchNextPage,
    TResult? Function(RefreshCharacters value)? refreshCharacters,
    TResult? Function(RefreshCharacter value)? refreshCharacter,
    TResult? Function(CharacterUpdated value)? characterUpdated,
  }) {
    return fetchNextPage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult Function(FetchNextPage value)? fetchNextPage,
    TResult Function(RefreshCharacters value)? refreshCharacters,
    TResult Function(RefreshCharacter value)? refreshCharacter,
    TResult Function(CharacterUpdated value)? characterUpdated,
    required TResult orElse(),
  }) {
    if (fetchNextPage != null) {
      return fetchNextPage(this);
    }
    return orElse();
  }
}

abstract class FetchNextPage implements CharacterListEvent {
  const factory FetchNextPage() = _$FetchNextPageImpl;
}

/// @nodoc
abstract class _$$RefreshCharactersImplCopyWith<$Res> {
  factory _$$RefreshCharactersImplCopyWith(_$RefreshCharactersImpl value,
          $Res Function(_$RefreshCharactersImpl) then) =
      __$$RefreshCharactersImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshCharactersImplCopyWithImpl<$Res>
    extends _$CharacterListEventCopyWithImpl<$Res, _$RefreshCharactersImpl>
    implements _$$RefreshCharactersImplCopyWith<$Res> {
  __$$RefreshCharactersImplCopyWithImpl(_$RefreshCharactersImpl _value,
      $Res Function(_$RefreshCharactersImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$RefreshCharactersImpl implements RefreshCharacters {
  const _$RefreshCharactersImpl();

  @override
  String toString() {
    return 'CharacterListEvent.refreshCharacters()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshCharactersImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchInitialCharacters,
    required TResult Function() fetchNextPage,
    required TResult Function() refreshCharacters,
    required TResult Function(int id) refreshCharacter,
    required TResult Function(Character character) characterUpdated,
  }) {
    return refreshCharacters();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchInitialCharacters,
    TResult? Function()? fetchNextPage,
    TResult? Function()? refreshCharacters,
    TResult? Function(int id)? refreshCharacter,
    TResult? Function(Character character)? characterUpdated,
  }) {
    return refreshCharacters?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchInitialCharacters,
    TResult Function()? fetchNextPage,
    TResult Function()? refreshCharacters,
    TResult Function(int id)? refreshCharacter,
    TResult Function(Character character)? characterUpdated,
    required TResult orElse(),
  }) {
    if (refreshCharacters != null) {
      return refreshCharacters();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchInitialCharacters value)
        fetchInitialCharacters,
    required TResult Function(FetchNextPage value) fetchNextPage,
    required TResult Function(RefreshCharacters value) refreshCharacters,
    required TResult Function(RefreshCharacter value) refreshCharacter,
    required TResult Function(CharacterUpdated value) characterUpdated,
  }) {
    return refreshCharacters(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult? Function(FetchNextPage value)? fetchNextPage,
    TResult? Function(RefreshCharacters value)? refreshCharacters,
    TResult? Function(RefreshCharacter value)? refreshCharacter,
    TResult? Function(CharacterUpdated value)? characterUpdated,
  }) {
    return refreshCharacters?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult Function(FetchNextPage value)? fetchNextPage,
    TResult Function(RefreshCharacters value)? refreshCharacters,
    TResult Function(RefreshCharacter value)? refreshCharacter,
    TResult Function(CharacterUpdated value)? characterUpdated,
    required TResult orElse(),
  }) {
    if (refreshCharacters != null) {
      return refreshCharacters(this);
    }
    return orElse();
  }
}

abstract class RefreshCharacters implements CharacterListEvent {
  const factory RefreshCharacters() = _$RefreshCharactersImpl;
}

/// @nodoc
abstract class _$$RefreshCharacterImplCopyWith<$Res> {
  factory _$$RefreshCharacterImplCopyWith(_$RefreshCharacterImpl value,
          $Res Function(_$RefreshCharacterImpl) then) =
      __$$RefreshCharacterImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$RefreshCharacterImplCopyWithImpl<$Res>
    extends _$CharacterListEventCopyWithImpl<$Res, _$RefreshCharacterImpl>
    implements _$$RefreshCharacterImplCopyWith<$Res> {
  __$$RefreshCharacterImplCopyWithImpl(_$RefreshCharacterImpl _value,
      $Res Function(_$RefreshCharacterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$RefreshCharacterImpl(
      null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$RefreshCharacterImpl implements RefreshCharacter {
  const _$RefreshCharacterImpl(this.id);

  @override
  final int id;

  @override
  String toString() {
    return 'CharacterListEvent.refreshCharacter(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshCharacterImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RefreshCharacterImplCopyWith<_$RefreshCharacterImpl> get copyWith =>
      __$$RefreshCharacterImplCopyWithImpl<_$RefreshCharacterImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchInitialCharacters,
    required TResult Function() fetchNextPage,
    required TResult Function() refreshCharacters,
    required TResult Function(int id) refreshCharacter,
    required TResult Function(Character character) characterUpdated,
  }) {
    return refreshCharacter(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchInitialCharacters,
    TResult? Function()? fetchNextPage,
    TResult? Function()? refreshCharacters,
    TResult? Function(int id)? refreshCharacter,
    TResult? Function(Character character)? characterUpdated,
  }) {
    return refreshCharacter?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchInitialCharacters,
    TResult Function()? fetchNextPage,
    TResult Function()? refreshCharacters,
    TResult Function(int id)? refreshCharacter,
    TResult Function(Character character)? characterUpdated,
    required TResult orElse(),
  }) {
    if (refreshCharacter != null) {
      return refreshCharacter(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchInitialCharacters value)
        fetchInitialCharacters,
    required TResult Function(FetchNextPage value) fetchNextPage,
    required TResult Function(RefreshCharacters value) refreshCharacters,
    required TResult Function(RefreshCharacter value) refreshCharacter,
    required TResult Function(CharacterUpdated value) characterUpdated,
  }) {
    return refreshCharacter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult? Function(FetchNextPage value)? fetchNextPage,
    TResult? Function(RefreshCharacters value)? refreshCharacters,
    TResult? Function(RefreshCharacter value)? refreshCharacter,
    TResult? Function(CharacterUpdated value)? characterUpdated,
  }) {
    return refreshCharacter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult Function(FetchNextPage value)? fetchNextPage,
    TResult Function(RefreshCharacters value)? refreshCharacters,
    TResult Function(RefreshCharacter value)? refreshCharacter,
    TResult Function(CharacterUpdated value)? characterUpdated,
    required TResult orElse(),
  }) {
    if (refreshCharacter != null) {
      return refreshCharacter(this);
    }
    return orElse();
  }
}

abstract class RefreshCharacter implements CharacterListEvent {
  const factory RefreshCharacter(final int id) = _$RefreshCharacterImpl;

  int get id;
  @JsonKey(ignore: true)
  _$$RefreshCharacterImplCopyWith<_$RefreshCharacterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CharacterUpdatedImplCopyWith<$Res> {
  factory _$$CharacterUpdatedImplCopyWith(_$CharacterUpdatedImpl value,
          $Res Function(_$CharacterUpdatedImpl) then) =
      __$$CharacterUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Character character});
}

/// @nodoc
class __$$CharacterUpdatedImplCopyWithImpl<$Res>
    extends _$CharacterListEventCopyWithImpl<$Res, _$CharacterUpdatedImpl>
    implements _$$CharacterUpdatedImplCopyWith<$Res> {
  __$$CharacterUpdatedImplCopyWithImpl(_$CharacterUpdatedImpl _value,
      $Res Function(_$CharacterUpdatedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? character = null,
  }) {
    return _then(_$CharacterUpdatedImpl(
      null == character
          ? _value.character
          : character // ignore: cast_nullable_to_non_nullable
              as Character,
    ));
  }
}

/// @nodoc

class _$CharacterUpdatedImpl implements CharacterUpdated {
  const _$CharacterUpdatedImpl(this.character);

  @override
  final Character character;

  @override
  String toString() {
    return 'CharacterListEvent.characterUpdated(character: $character)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CharacterUpdatedImpl &&
            (identical(other.character, character) ||
                other.character == character));
  }

  @override
  int get hashCode => Object.hash(runtimeType, character);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CharacterUpdatedImplCopyWith<_$CharacterUpdatedImpl> get copyWith =>
      __$$CharacterUpdatedImplCopyWithImpl<_$CharacterUpdatedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchInitialCharacters,
    required TResult Function() fetchNextPage,
    required TResult Function() refreshCharacters,
    required TResult Function(int id) refreshCharacter,
    required TResult Function(Character character) characterUpdated,
  }) {
    return characterUpdated(character);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchInitialCharacters,
    TResult? Function()? fetchNextPage,
    TResult? Function()? refreshCharacters,
    TResult? Function(int id)? refreshCharacter,
    TResult? Function(Character character)? characterUpdated,
  }) {
    return characterUpdated?.call(character);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchInitialCharacters,
    TResult Function()? fetchNextPage,
    TResult Function()? refreshCharacters,
    TResult Function(int id)? refreshCharacter,
    TResult Function(Character character)? characterUpdated,
    required TResult orElse(),
  }) {
    if (characterUpdated != null) {
      return characterUpdated(character);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchInitialCharacters value)
        fetchInitialCharacters,
    required TResult Function(FetchNextPage value) fetchNextPage,
    required TResult Function(RefreshCharacters value) refreshCharacters,
    required TResult Function(RefreshCharacter value) refreshCharacter,
    required TResult Function(CharacterUpdated value) characterUpdated,
  }) {
    return characterUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult? Function(FetchNextPage value)? fetchNextPage,
    TResult? Function(RefreshCharacters value)? refreshCharacters,
    TResult? Function(RefreshCharacter value)? refreshCharacter,
    TResult? Function(CharacterUpdated value)? characterUpdated,
  }) {
    return characterUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchInitialCharacters value)? fetchInitialCharacters,
    TResult Function(FetchNextPage value)? fetchNextPage,
    TResult Function(RefreshCharacters value)? refreshCharacters,
    TResult Function(RefreshCharacter value)? refreshCharacter,
    TResult Function(CharacterUpdated value)? characterUpdated,
    required TResult orElse(),
  }) {
    if (characterUpdated != null) {
      return characterUpdated(this);
    }
    return orElse();
  }
}

abstract class CharacterUpdated implements CharacterListEvent {
  const factory CharacterUpdated(final Character character) =
      _$CharacterUpdatedImpl;

  Character get character;
  @JsonKey(ignore: true)
  _$$CharacterUpdatedImplCopyWith<_$CharacterUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
