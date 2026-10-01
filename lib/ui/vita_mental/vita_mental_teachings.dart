import 'dart:math';
import 'package:flutter/material.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/shared/shared_module_container.dart';

class VitaMentalTeachings extends StatefulWidget {
  const VitaMentalTeachings({super.key});

  @override
  State<VitaMentalTeachings> createState() => _VitaMentalTeachingsState();
}

class _VitaMentalTeachingsState extends State<VitaMentalTeachings> {
  int? _quoteIndex;
  late List<String> _quotes;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // We get the localizations here so we can read the quotes and count them
    if (_quoteIndex == null) {
      final l10n = AppLocalizations.of(context)!;
      _quotes = [
        l10n.motivationalQuote1,
        l10n.motivationalQuote2,
        l10n.motivationalQuote3,
        l10n.motivationalQuote4,
        l10n.motivationalQuote5,
        // When you add more quotes in the future, just add them to this list:
        // l10n.motivationalQuote6,
      ];
      
      // Automatically calculate based on the number of quotes available
      _quoteIndex = Random().nextInt(_quotes.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // 60% of screen height, subtracting padding space if needed.
    final cardHeight = MediaQuery.of(context).size.height * 0.6;

    return SharedModuleContainer(
      title: l10n.teachings,
      children: [
        // 60% Screen Height Motivational Card
        Container(
          height: cardHeight,
          margin: const EdgeInsets.only(bottom: 16.0),
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16.0),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background Image
              Image.asset(
                'assets/images/motivational_bg.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey.shade800),
              ),
              // Motivational Text
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
                  child: Text(
                    _quotes[_quoteIndex!],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF33737C),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Existing Options Below
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
          child: Text(l10n.categories, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.video_library),
              title: Text(l10n.mindfulnessVideos),
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.article),
              title: Text(l10n.cognitiveExercises),
            ),
          ),
        ),
      ],
    );
  }
}
