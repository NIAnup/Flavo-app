import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class FileUtils {
  static FileUtils? _instance;
  static FileUtils get instance => _instance ??= FileUtils._();
  FileUtils._();

  /// Read file from assets
  static Future<String> readAssetFile(String path) async {
    try {
      return await rootBundle.loadString(path);
    } catch (e) {
      print('Error reading asset file: $e');
      return '';
    }
  }

  /// Read JSON file from assets
  static Future<Map<String, dynamic>> readJsonAsset(String path) async {
    try {
      final String jsonString = await readAssetFile(path);
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      print('Error reading JSON asset: $e');
      return {};
    }
  }

  /// Write file to local storage
  static Future<bool> writeLocalFile(String fileName, String content) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(content);
      return true;
    } catch (e) {
      print('Error writing local file: $e');
      return false;
    }
  }

  /// Read file from local storage
  static Future<String> readLocalFile(String fileName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      if (await file.exists()) {
        return await file.readAsString();
      }
      return '';
    } catch (e) {
      print('Error reading local file: $e');
      return '';
    }
  }

  /// Read JSON file from local storage
  static Future<Map<String, dynamic>> readJsonLocal(String fileName) async {
    try {
      final String jsonString = await readLocalFile(fileName);
      if (jsonString.isNotEmpty) {
        return json.decode(jsonString) as Map<String, dynamic>;
      }
      return {};
    } catch (e) {
      print('Error reading JSON local: $e');
      return {};
    }
  }

  /// Check if file exists in local storage
  static Future<bool> fileExists(String fileName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      return await file.exists();
    } catch (e) {
      print('Error checking file existence: $e');
      return false;
    }
  }

  /// Delete file from local storage
  static Future<bool> deleteLocalFile(String fileName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      print('Error deleting local file: $e');
      return false;
    }
  }

  /// Get file size
  static Future<int> getFileSize(String fileName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      print('Error getting file size: $e');
      return 0;
    }
  }

  /// List all files in documents directory
  static Future<List<String>> listLocalFiles() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final files = directory.listSync();
      return files
          .where((file) => file is File)
          .map((file) => file.path.split('/').last)
          .toList();
    } catch (e) {
      print('Error listing local files: $e');
      return [];
    }
  }

  /// Create directory if it doesn't exist
  static Future<bool> createDirectory(String dirName) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final dir = Directory('${directory.path}/$dirName');
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      return true;
    } catch (e) {
      print('Error creating directory: $e');
      return false;
    }
  }

  /// Get application documents directory path
  static Future<String> getDocumentsPath() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      return directory.path;
    } catch (e) {
      print('Error getting documents path: $e');
      return '';
    }
  }

  /// Copy file from assets to local storage
  static Future<bool> copyAssetToLocal(
      String assetPath, String localFileName) async {
    try {
      final String content = await readAssetFile(assetPath);
      return await writeLocalFile(localFileName, content);
    } catch (e) {
      print('Error copying asset to local: $e');
      return false;
    }
  }

  /// Backup file
  static Future<bool> backupFile(String fileName) async {
    try {
      final String content = await readLocalFile(fileName);
      if (content.isNotEmpty) {
        final String backupName =
            '${fileName}_backup_${DateTime.now().millisecondsSinceEpoch}';
        return await writeLocalFile(backupName, content);
      }
      return false;
    } catch (e) {
      print('Error backing up file: $e');
      return false;
    }
  }

  /// Restore file from backup
  static Future<bool> restoreFile(
      String fileName, String backupFileName) async {
    try {
      final String content = await readLocalFile(backupFileName);
      if (content.isNotEmpty) {
        return await writeLocalFile(fileName, content);
      }
      return false;
    } catch (e) {
      print('Error restoring file: $e');
      return false;
    }
  }
}
