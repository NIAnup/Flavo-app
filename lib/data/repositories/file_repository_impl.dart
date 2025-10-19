import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart' hide FileType;
import '../../domain/entities/uploaded_file_entity.dart';
import '../../domain/repositories/file_repository.dart';
import '../datasources/file_remote_datasource.dart';

class FileRepositoryImpl implements FileRepository {
  final FileRemoteDataSource remoteDataSource;
  final ImagePicker imagePicker;

  FileRepositoryImpl({
    required this.remoteDataSource,
    required this.imagePicker,
  });

  @override
  Future<UploadedFileEntity> uploadFile({
    required String filePath,
    required FileType type,
    String? fileName,
  }) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('File does not exist');
      }

      final uploadedFile = await remoteDataSource.uploadFile(
        file: file,
        type: type,
        fileName: fileName,
      );

      return uploadedFile;
    } catch (e) {
      throw Exception('File upload failed: $e');
    }
  }

  @override
  Future<List<UploadedFileEntity>> uploadMultipleFiles({
    required List<String> filePaths,
    required FileType type,
  }) async {
    try {
      final files = filePaths.map((path) => File(path)).toList();

      // Check if all files exist
      for (final file in files) {
        if (!await file.exists()) {
          throw Exception('File ${file.path} does not exist');
        }
      }

      final uploadedFiles = await remoteDataSource.uploadMultipleFiles(
        files: files,
        type: type,
      );

      return uploadedFiles;
    } catch (e) {
      throw Exception('Multiple file upload failed: $e');
    }
  }

  @override
  Future<void> deleteFile(String fileId) async {
    try {
      await remoteDataSource.deleteFile(fileId);
    } catch (e) {
      throw Exception('File deletion failed: $e');
    }
  }

  @override
  Future<String?> pickImage({bool fromCamera = false}) async {
    try {
      final XFile? image = await imagePicker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );

      return image?.path;
    } catch (e) {
      throw Exception('Image picking failed: $e');
    }
  }

  @override
  Future<String?> pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        return result.files.first.path;
      }
      return null;
    } catch (e) {
      throw Exception('Document picking failed: $e');
    }
  }

  @override
  Future<List<String>> pickMultipleImages({bool fromCamera = false}) async {
    try {
      final List<XFile> images = await imagePicker.pickMultiImage(
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );

      return images.map((image) => image.path).toList();
    } catch (e) {
      throw Exception('Multiple image picking failed: $e');
    }
  }

  @override
  Future<List<String>> pickMultipleDocuments() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
      );

      if (result != null && result.files.isNotEmpty) {
        return result.files.map((file) => file.path!).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Multiple document picking failed: $e');
    }
  }
}
