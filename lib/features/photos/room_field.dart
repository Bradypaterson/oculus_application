import 'package:material_ui/material_ui.dart';

/// Optional room box that suggests rooms as you type.
class RoomField extends StatelessWidget {
  const RoomField({
    super.key,
    required this.suggestions,
    required this.onController,
    this.initial,
  });

  final List<String> suggestions;
  final String? initial;

  /// Hands back the text controller so the form can read it when saving.
  final ValueChanged<TextEditingController> onController;

  @override
  Widget build(BuildContext context) => Autocomplete<String>(
        initialValue: TextEditingValue(text: initial ?? ''),
        optionsBuilder: (value) {
          final q = value.text.trim().toLowerCase();
          return suggestions
              .where((s) => q.isEmpty || s.toLowerCase().contains(q));
        },
        fieldViewBuilder: (context, controller, focus, onSubmit) {
          onController(controller);
          return TextField(
            controller: controller,
            focusNode: focus,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Room (optional)',
              hintText: 'Kitchen, Bedroom...',
              border: OutlineInputBorder(),
            ),
          );
        },
      );
}
