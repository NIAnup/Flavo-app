import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/language_controller.dart';

class TransText extends StatelessWidget {
  final String textKey;
  final Map<String, String>? params;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDirection? textDirection;
  final double? textScaleFactor;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;
  final bool? softWrap;
  final double? textScaleFactorOverride;

  const TransText(
    this.textKey, {
    super.key,
    this.params,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDirection,
    this.textScaleFactor,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.softWrap,
    this.textScaleFactorOverride,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        final translatedText = controller.translate(textKey, params: params);

        return Text(
          translatedText,
          style: style,
          textAlign: textAlign,
          maxLines: maxLines,
          overflow: overflow,
          textDirection: textDirection,
          textScaleFactor: textScaleFactor,
          strutStyle: strutStyle,
          textWidthBasis: textWidthBasis,
          textHeightBehavior: textHeightBehavior,
          selectionColor: selectionColor,
          softWrap: softWrap,
        );
      },
    );
  }
}

// Reactive version using Obx
class TransTextRx extends StatelessWidget {
  final String textKey;
  final Map<String, String>? params;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDirection? textDirection;
  final double? textScaleFactor;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;
  final bool? softWrap;

  const TransTextRx(
    this.textKey, {
    super.key,
    this.params,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textDirection,
    this.textScaleFactor,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.softWrap,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final controller = Get.find<LanguageController>();
      final translatedText = controller.translate(textKey, params: params);

      return Text(
        translatedText,
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        textDirection: textDirection,
        textScaleFactor: textScaleFactor,
        strutStyle: strutStyle,
        textWidthBasis: textWidthBasis,
        textHeightBehavior: textHeightBehavior,
        selectionColor: selectionColor,
        softWrap: softWrap,
      );
    });
  }
}

// Rich text version for complex formatting
class TransRichText extends StatelessWidget {
  final String textKey;
  final Map<String, String>? params;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final bool? softWrap;
  final TextOverflow? overflow;
  final double? textScaleFactor;
  final int? maxLines;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;
  final StrutStyle? strutStyle;

  const TransRichText(
    this.textKey, {
    super.key,
    this.params,
    this.style,
    this.textAlign,
    this.textDirection,
    this.softWrap,
    this.overflow,
    this.textScaleFactor,
    this.maxLines,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.strutStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      builder: (controller) {
        final translatedText = controller.translate(textKey, params: params);

        return RichText(
          text: TextSpan(
            text: translatedText,
            style: style,
          ),
          textAlign: textAlign ?? TextAlign.start,
          textDirection: textDirection,
          softWrap: softWrap ?? true,
          overflow: overflow ?? TextOverflow.clip,
          textScaleFactor: textScaleFactor ?? 1.0,
          maxLines: maxLines,
          textWidthBasis: textWidthBasis ?? TextWidthBasis.parent,
          textHeightBehavior: textHeightBehavior,
          selectionColor: selectionColor,
          strutStyle: strutStyle,
        );
      },
    );
  }
}
