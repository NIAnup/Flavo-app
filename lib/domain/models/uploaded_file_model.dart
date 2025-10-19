import '../entities/uploaded_file_entity.dart';

class UploadedFileModel extends UploadedFileEntity {
  const UploadedFileModel({
    required super.id,
    required super.fileName,
    required super.filePath,
    super.url,
    required super.type,
    required super.size,
    super.mimeType,
    required super.uploadedAt,
  });

  factory UploadedFileModel.fromJson(Map<String, dynamic> json) {
    return UploadedFileModel(
      id: json['id'] ?? '',
      fileName: json['fileName'] ?? '',
      filePath: json['filePath'] ?? '',
      url: json['url'],
      type: FileType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => FileType.document,
      ),
      size: json['size'] ?? 0,
      mimeType: json['mimeType'],
      uploadedAt: DateTime.parse(json['uploadedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'filePath': filePath,
      'url': url,
      'type': type.name,
      'size': size,
      'mimeType': mimeType,
      'uploadedAt': uploadedAt.toIso8601String(),
    };
  }

  UploadedFileModel copyWith({
    String? id,
    String? fileName,
    String? filePath,
    String? url,
    FileType? type,
    int? size,
    String? mimeType,
    DateTime? uploadedAt,
  }) {
    return UploadedFileModel(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      filePath: filePath ?? this.filePath,
      url: url ?? this.url,
      type: type ?? this.type,
      size: size ?? this.size,
      mimeType: mimeType ?? this.mimeType,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }
}
