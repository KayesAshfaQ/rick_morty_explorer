import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/character.dart';

part 'local_edits_state.freezed.dart';

@freezed
class LocalEditsState with _$LocalEditsState {
  const factory LocalEditsState.initial() = LocalEditsInitial;
  const factory LocalEditsState.loading() = LocalEditsLoading;
  const factory LocalEditsState.loaded(List<Character> edits) = LocalEditsLoaded;
  const factory LocalEditsState.error(String message) = LocalEditsError;
}
