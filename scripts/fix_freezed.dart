import 'dart:io';

void main() {
  final dir = Directory('lib/domain/models');
  final files = dir.listSync().whereType<File>();
  for (var file in files) {
    if (file.path.endsWith('.dart') && !file.path.endsWith('.freezed.dart') && !file.path.endsWith('.g.dart')) {
      var content = file.readAsStringSync();
      
      // If it contains the bad abstract class $1, let's look for the factory name to restore it
      final factoryMatch = RegExp(r'factory (\w+)\(').firstMatch(content);
      if (factoryMatch != null) {
        final className = factoryMatch.group(1)!;
        content = content.replaceAll(
          '@freezed\nabstract class \$1 with _\$\$1', 
          '@freezed\nabstract class $className with _\$$className'
        );
      }
      
      file.writeAsStringSync(content);
    }
  }
}
