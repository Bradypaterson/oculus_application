import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// The weather license asks for this credit, with a link to its terms, wherever
/// the weather is shown.
class WeatherCredit extends StatelessWidget {
  const WeatherCredit({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = color ?? theme.colorScheme.onSurfaceVariant;
    return InkWell(
      onTap: () => launchUrl(
        Uri.https('creativecommons.org', '/licenses/by/4.0/'),
        mode: LaunchMode.externalApplication,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          'Weather data: MET Norway (CC BY 4.0)',
          style: theme.textTheme.labelSmall?.copyWith(
            color: ink,
            decoration: TextDecoration.underline,
            decorationColor: ink,
          ),
        ),
      ),
    );
  }
}
