import 'package:freezed_annotation/freezed_annotation.dart';

part 'local_edits_event.freezed.dart';

@freezed
class LocalEditsEvent with _$LocalEditsEvent {
  const factory LocalEditsEvent.load() = LocalEditsLoad;
  const factory LocalEditsEvent.resetOne(int id) = LocalEditsResetOne;
  const factory LocalEditsEvent.resetAll() = LocalEditsResetAll;
}
