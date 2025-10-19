import '../../repositories/file_repository.dart';

class PickImageUseCase {
  final FileRepository repository;

  PickImageUseCase(this.repository);

  Future<String?> call({bool fromCamera = false}) async {
    return await repository.pickImage(fromCamera: fromCamera);
  }
}
