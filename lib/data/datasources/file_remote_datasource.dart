import 'dart:io';
import 'package:dio/dio.dart';
import '../../domain/entities/uploaded_file_entity.dart';
import '../../domain/models/uploaded_file_model.dart';

abstract class FileRemoteDataSource {
  Future<UploadedFileEntity> uploadFile({
    required File file,
    required FileType type,
    String? fileName,
  });

  Future<List<UploadedFileEntity>> uploadMultipleFiles({
    required List<File> files,
    required FileType type,
  });

  Future<void> deleteFile(String fileId);
}

class FileRemoteDataSourceImpl implements FileRemoteDataSource {
  final Dio dio;

  FileRemoteDataSourceImpl({required this.dio});

  @override
  Future<UploadedFileEntity> uploadFile({
    required File file,
    required FileType type,
    String? fileName,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          file.path,
          filename: fileName ?? file.path.split('/').last,
        ),
        'type': type.name,
      });

      final response = await dio.post('/files/upload', data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return UploadedFileModel.fromJson(response.data['file']);
      } else {
        throw Exception('File upload failed: ${response.data['message']}');
      }
    } catch (e) {
      throw Exception('File upload failed: $e');
    }
  }

  @override
  Future<List<UploadedFileEntity>> uploadMultipleFiles({
    required List<File> files,
    required FileType type,
  }) async {
    try {
      final formData = FormData();
      
      for (int i = 0; i < files.length; i++) {
        formData.files.add(MapEntry(
          'files',
          await MultipartFile.fromFile(
            files[i].path,
            filename: files[i].path.split('/').last,
          ),
        ));
      }
      
      formData.fields.add(MapEntry('type', type.name));

      final response = await dio.post('/files/upload-multiple', data: formData);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<dynamic> filesJson = response.data['files'];
        return filesJson
            .map((fileJson) => UploadedFileModel.fromJson(fileJson))
            .toList();
      } else {
        throw Exception('Multiple file upload failed: ${response.data['message']}');
      }
    } catch (e) {
      throw Exception('Multiple file upload failed: $e');
    }
  }

  @override
  Future<void> deleteFile(String fileId) async {
    try {
      final response = await dio.delete('/files/$fileId');

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('File deletion failed: ${response.data['message']}');
      }
    } catch (e) {
      throw Exception('File deletion failed: $e');
    }
  }
}
