import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/character.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../bloc/edit_character/edit_character_bloc.dart';
import '../bloc/edit_character/edit_character_event.dart';
import '../bloc/edit_character/edit_character_state.dart';

/// Shows the edit-character bottom sheet and returns the updated [Character]
/// on success, or null if the user dismisses without saving.
Future<Character?> showEditCharacterDialog(
  BuildContext context,
  Character character,
) {
  return showModalBottomSheet<Character>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => BlocProvider<EditCharacterBloc>(
      create: (ctx) => di.sl<EditCharacterBloc>(),
      child: _EditCharacterSheet(character: character),
    ),
  );
}

class _EditCharacterSheet extends StatefulWidget {
  final Character character;

  const _EditCharacterSheet({required this.character});

  @override
  State<_EditCharacterSheet> createState() => _EditCharacterSheetState();
}

class _EditCharacterSheetState extends State<_EditCharacterSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _statusCtrl;
  late final TextEditingController _speciesCtrl;
  late final TextEditingController _typeCtrl;
  late final TextEditingController _genderCtrl;
  late final TextEditingController _originCtrl;
  late final TextEditingController _locationCtrl;

  @override
  void initState() {
    super.initState();
    final c = widget.character;
    _nameCtrl = TextEditingController(text: c.name);
    _statusCtrl = TextEditingController(text: c.status);
    _speciesCtrl = TextEditingController(text: c.species);
    _typeCtrl = TextEditingController(text: c.type);
    _genderCtrl = TextEditingController(text: c.gender);
    _originCtrl = TextEditingController(text: c.originName);
    _locationCtrl = TextEditingController(text: c.locationName);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _statusCtrl.dispose();
    _speciesCtrl.dispose();
    _typeCtrl.dispose();
    _genderCtrl.dispose();
    _originCtrl.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final updated = widget.character.copyWith(
      name: _nameCtrl.text.trim(),
      status: _statusCtrl.text.trim(),
      species: _speciesCtrl.text.trim(),
      type: _typeCtrl.text.trim(),
      gender: _genderCtrl.text.trim(),
      originName: _originCtrl.text.trim(),
      locationName: _locationCtrl.text.trim(),
    );

    context.read<EditCharacterBloc>().add(
      EditCharacterEvent.submitted(updated),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocConsumer<EditCharacterBloc, EditCharacterState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (updatedCharacter) {
            Navigator.of(context).pop(updatedCharacter);
          },
          error: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: colorScheme.error,
              ),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isSaving = state.maybeWhen(
          saving: () => true,
          orElse: () => false,
        );

        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                Text(
                  'Edit Character',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                _Field(label: 'Name', controller: _nameCtrl, required: true),
                _Field(
                  label: 'Status',
                  controller: _statusCtrl,
                  required: true,
                ),
                _Field(
                  label: 'Species',
                  controller: _speciesCtrl,
                  required: true,
                ),
                _Field(label: 'Type', controller: _typeCtrl),
                _Field(
                  label: 'Gender',
                  controller: _genderCtrl,
                  required: true,
                ),
                _Field(
                  label: 'Origin',
                  controller: _originCtrl,
                  required: true,
                ),
                _Field(
                  label: 'Location',
                  controller: _locationCtrl,
                  required: true,
                ),

                const SizedBox(height: 24),

                FilledButton(
                  onPressed: isSaving ? null : () => _submit(context),
                  child: isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Save Changes'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: isSaving
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool required;

  const _Field({
    required this.label,
    required this.controller,
    this.required = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        validator: required
            ? (v) =>
                  (v == null || v.trim().isEmpty) ? '$label is required' : null
            : null,
      ),
    );
  }
}
