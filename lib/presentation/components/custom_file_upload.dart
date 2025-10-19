import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/style/text_style.dart';

class CustomFileUpload extends StatelessWidget {
  final String? filePath;
  final String? imageUrl;
  final String label;
  final String? hintText;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final bool isImage;
  final bool allowMultiple;
  final List<String>? multipleFilePaths;
  final List<String>? multipleImageUrls;

  const CustomFileUpload({
    super.key,
    this.filePath,
    this.imageUrl,
    required this.label,
    this.hintText,
    required this.onTap,
    this.onRemove,
    this.isImage = true,
    this.allowMultiple = false,
    this.multipleFilePaths,
    this.multipleImageUrls,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.pSemiBold.copyWith(
            fontSize: 16,
            color: AppColor.textColourDarkBlack(context),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.lightGrey,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
              color: AppColor.cardBackgroudcolor(context),
            ),
            child: _buildContent(context),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    if (allowMultiple) {
      return _buildMultipleFiles(context);
    } else {
      return _buildSingleFile(context);
    }
  }

  Widget _buildSingleFile(BuildContext context) {
    if (filePath != null || imageUrl != null) {
      return Row(
        children: [
          if (isImage) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 60,
                height: 60,
                child: filePath != null
                    ? Image.file(
                        File(filePath!),
                        fit: BoxFit.cover,
                      )
                    : CachedNetworkImage(
                        imageUrl: imageUrl!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColor.lightGrey,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColor.lightGrey,
                          child: const Icon(Icons.error),
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 12),
          ] else ...[
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColor.lightGreenConstant.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.description,
                color: AppColor.lightGreenConstant,
                size: 30,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  filePath?.split('/').last ?? imageUrl?.split('/').last ?? 'File',
                  style: AppTextStyle.pMedium.copyWith(
                    color: AppColor.textColourDarkBlack(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Tap to change',
                  style: AppTextStyle.pRegular.copyWith(
                    color: AppColor.lightGreenConstant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (onRemove != null)
            IconButton(
              onPressed: onRemove,
              icon: const Icon(
                Icons.close,
                color: AppColor.redColor,
              ),
            ),
        ],
      );
    }

    return Row(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColor.lightGreenConstant.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isImage ? Icons.camera_alt : Icons.upload_file,
            color: AppColor.lightGreenConstant,
            size: 30,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hintText ?? (isImage ? 'Tap to upload image' : 'Tap to upload file'),
                style: AppTextStyle.pMedium.copyWith(
                  color: AppColor.textColourDarkBlack(context),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isImage ? 'Camera or Gallery' : 'Choose file',
                style: AppTextStyle.pRegular.copyWith(
                  color: AppColor.lightGreenConstant,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMultipleFiles(BuildContext context) {
    final files = multipleFilePaths ?? [];
    final urls = multipleImageUrls ?? [];

    if (files.isEmpty && urls.isEmpty) {
      return Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColor.lightGreenConstant.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isImage ? Icons.photo_library : Icons.folder_open,
              color: AppColor.lightGreenConstant,
              size: 30,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hintText ?? (isImage ? 'Tap to upload images' : 'Tap to upload files'),
                  style: AppTextStyle.pMedium.copyWith(
                    color: AppColor.textColourDarkBlack(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Multiple files allowed',
                  style: AppTextStyle.pRegular.copyWith(
                    color: AppColor.lightGreenConstant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        Row(
          children: [
            Text(
              '${files.length + urls.length} file(s) selected',
              style: AppTextStyle.pMedium.copyWith(
                color: AppColor.textColourDarkBlack(context),
              ),
            ),
            const Spacer(),
            if (onRemove != null)
              TextButton(
                onPressed: onRemove,
                child: Text(
                  'Remove All',
                  style: AppTextStyle.pRegular.copyWith(
                    color: AppColor.redColor,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: files.length + urls.length,
            itemBuilder: (context, index) {
              final isUrl = index >= files.length;
              final url = isUrl ? urls[index - files.length] : null;
              final filePath = isUrl ? null : files[index];

              return Container(
                width: 80,
                margin: const EdgeInsets.only(right: 8),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 80,
                        height: 80,
                        child: isImage
                            ? (filePath != null
                                ? Image.file(
                                    File(filePath),
                                    fit: BoxFit.cover,
                                  )
                                : CachedNetworkImage(
                                    imageUrl: url!,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Container(
                                      color: AppColor.lightGrey,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) => Container(
                                      color: AppColor.lightGrey,
                                      child: const Icon(Icons.error),
                                    ),
                                  ))
                            : Container(
                                decoration: BoxDecoration(
                                  color: AppColor.lightGreenConstant.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.description,
                                    color: AppColor.lightGreenConstant,
                                  ),
                                ),
                              ),
                      ),
                    ),
                    if (onRemove != null)
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: onRemove,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: AppColor.redColor,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: AppColor.whiteColor,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
