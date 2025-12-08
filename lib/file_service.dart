import 'dart:io';
import 'package:path_provider/path_provider.dart';

const String fileName = 'sign_file.txt';
Future<String> get _localPath async {
  final directory = await getApplicationSupportDirectory();
  return directory.path;
}

Future<File> get _localFile async {
  final path = await _localPath;
  return File('$path/$fileName');
}


Future<void> save(String username, String password, String department) async {
  final file = await _localFile;
  String newEntry = "username_$username, password_$password, department_$department\n";

  String content = '';
  if (await file.exists()) {
    content = await file.readAsString();
  }

  bool found = false;
  List<String> lines = content.split('\n').where((line) => line.isNotEmpty).toList();
  for (int i = 0; i < lines.length; i++) {
    if (lines[i].contains('username_$username,')) {
      lines[i] = newEntry.trim();
      found = true;
      break;
    }
  }

  String finalContent;
  if (found) {
    finalContent = lines.join('\n') + (lines.isEmpty ? '' : '\n');
  } else {
    finalContent = content + newEntry;
  }

  await file.writeAsString(finalContent);
}


Future<bool> checkValue(String username, String password) async {
  try {
    final file = await _localFile;
    if (!await file.exists()) {
      return false;
    }

    String contents = await file.readAsString();

    String searchPattern = "username_$username, password_$password,";

    return contents.contains(searchPattern);

  } catch (e) {
    print("Error reading file: $e");
    return false;
  }
}