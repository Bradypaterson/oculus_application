import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../data/database/app_database.dart';
import 'job_address.dart';

/// Every word typed must appear somewhere in the job's client, address, claim
/// number, phone, carrier, adjuster or branch. Empty search matches everything.
bool jobMatchesQuery(Job job, String query) {
  final words = query
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.isEmpty) return true;
  final hay = [
    job.clientName,
    for (final a in job.addresses) a.address,
    job.claimNumber,
    job.clientPhone,
    job.insuranceCarrier,
    job.adjusterName,
    job.branch,
  ].whereType<String>().join(' ').toLowerCase();
  return words.every(hay.contains);
}

/// Search box that filters as you type. Used on every screen that lists jobs.
class JobSearchField extends StatefulWidget {
  const JobSearchField({
    super.key,
    required this.onChanged,
    this.hint = 'Search client, address, claim number',
    this.bubble = false,
    this.autofocus = false,
  });

  final ValueChanged<String> onChanged;
  final String hint;

  /// A filled, fully rounded box that stands on its own on the page.
  final bool bubble;

  /// Opens the keyboard as soon as the box appears.
  final bool autofocus;

  @override
  State<JobSearchField> createState() => _JobSearchFieldState();
}

class _JobSearchFieldState extends State<JobSearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    OutlineInputBorder pill(Color color, double width) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide(color: color, width: width),
        );
    return TextField(
      controller: _controller,
      autofocus: widget.autofocus,
      onChanged: (v) {
        setState(() {});
        widget.onChanged(v);
      },
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hint,
        isDense: true,
        filled: widget.bubble,
        fillColor: widget.bubble ? colors.panel : null,
        contentPadding: widget.bubble
            ? const EdgeInsets.symmetric(horizontal: 20, vertical: 14)
            : null,
        border: const OutlineInputBorder(),
        enabledBorder: widget.bubble ? pill(colors.border, 1) : null,
        focusedBorder: widget.bubble ? pill(colors.teal, 2) : null,
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Clear',
                icon: const Icon(Icons.close),
                onPressed: () {
                  _controller.clear();
                  setState(() {});
                  widget.onChanged('');
                },
              ),
      ),
    );
  }
}
