import '../../entities/uploaded_file_entity.dart';
import '../../repositories/file_repository.dart';

class UploadFileUseCase {
  final FileRepository repository;

  UploadFileUseCase(this.repository);

  Future<UploadedFileEntity> call({
    required String filePath,
    required FileType type,
    String? fileName,
  }) async {
    return await repository.uploadFile(
      filePath: filePath,
      type: type,
      fileName: fileName,
    );
  }
}
