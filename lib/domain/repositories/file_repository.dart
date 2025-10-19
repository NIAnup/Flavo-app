import '../entities/uploaded_file_entity.dart';

abstract class FileRepository {
  Future<UploadedFileEntity> uploadFile({
    required String filePath,
    required FileType type,
    String? fileName,
  });

  Future<List<UploadedFileEntity>> uploadMultipleFiles({
    required List<String> filePaths,
    required FileType type,
  });

  Future<void> deleteFile(String fileId);

  Future<String?> pickImage({bool fromCamera = false});

  Future<String?> pickDocument();

  Future<List<String>> pickMultipleImages({bool fromCamera = false});

  Future<List<String>> pickMultipleDocuments();
}
