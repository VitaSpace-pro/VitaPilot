import 'dart:io';
import 'dart:convert';

void main() async {
  final dir = Directory('lib/l10n');
  final files = dir.listSync().where((f) => f.path.endsWith('.arb'));

  for (final file in files) {
    if (file is File) {
      final content = await file.readAsString();
      if (content.trim().isEmpty) continue;
      
      final Map<String, dynamic> json = jsonDecode(content);
      
      json['motivationalQuote1'] = 'Quote 1';
      json['motivationalQuote2'] = 'Quote 2';
      json['motivationalQuote3'] = 'Quote 3';
      json['motivationalQuote4'] = 'Quote 4';
      json['motivationalQuote5'] = 'Quote 5';
      
      const encoder = JsonEncoder.withIndent('  ');
      await file.writeAsString(encoder.convert(json));
    }
  }
}
