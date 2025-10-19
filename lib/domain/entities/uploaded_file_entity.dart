import 'package:equatable/equatable.dart';

enum FileType { image, document, certificate }

class UploadedFileEntity extends Equatable {
  final String id;
  final String fileName;
  final String filePath;
  final String? url;
  final FileType type;
  final int size;
  final String? mimeType;
  final DateTime uploadedAt;

  const UploadedFileEntity({
    required this.id,
    required this.fileName,
    required this.filePath,
    this.url,
    required this.type,
    required this.size,
    this.mimeType,
    required this.uploadedAt,
  });

  @override
  List<Object?> get props => [
        id,
        fileName,
        filePath,
        url,
        type,
        size,
        mimeType,
        uploadedAt,
      ];
}
