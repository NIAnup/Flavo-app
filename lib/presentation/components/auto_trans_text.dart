import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auto_language_controller.dart';

/// AutoTransText - Automatically translates text without manual JSON files
class AutoTransText extends StatefulWidget {
  final String text;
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
  final String? targetLanguage;
  final bool showLoadingIndicator;
  final Widget? loadingWidget;

  const AutoTransText(
    this.text, {
    super.key,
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
    this.targetLanguage,
    this.showLoadingIndicator = true,
    this.loadingWidget,
  });

  @override
  State<AutoTransText> createState() => _AutoTransTextState();
}

class _AutoTransTextState extends State<AutoTransText> {
  String _translatedText = '';
  bool _isLoading = false;
  bool _hasTranslated = false;

  @override
  void initState() {
    super.initState();
    _translatedText = widget.text;
    _translateText();
  }

  @override
  void didUpdateWidget(AutoTransText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text ||
        oldWidget.targetLanguage != widget.targetLanguage) {
      _translateText();
    }
  }

  Future<void> _translateText() async {
    if (widget.text.isEmpty) return;

    try {
      setState(() {
        _isLoading = true;
      });

      final controller = Get.find<AutoLanguageController>();
      final translatedText = await controller.translateText(
        widget.text,
        targetLanguage: widget.targetLanguage,
      );

      if (mounted) {
        setState(() {
          _translatedText = translatedText;
          _isLoading = false;
          _hasTranslated = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _translatedText = widget.text; // Fallback to original text
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AutoLanguageController>(
      builder: (controller) {
        // Re-translate when language changes
        if (controller.currentLanguage != widget.targetLanguage &&
            _hasTranslated) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _translateText();
          });
        }

        if (_isLoading && widget.showLoadingIndicator) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.loadingWidget ??
                  SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        widget.style?.color ??
                            Theme.of(context).textTheme.bodyMedium?.color ??
                            Colors.black,
                      ),
                    ),
                  ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  widget.text, // Show original text while loading
                  style: widget.style,
                  textAlign: widget.textAlign,
                  maxLines: widget.maxLines,
                  overflow: widget.overflow,
                  textDirection: widget.textDirection,
                  textScaleFactor: widget.textScaleFactor,
                  strutStyle: widget.strutStyle,
                  textWidthBasis: widget.textWidthBasis,
                  textHeightBehavior: widget.textHeightBehavior,
                  selectionColor: widget.selectionColor,
                  softWrap: widget.softWrap,
                ),
              ),
            ],
          );
        }

        return Text(
          _translatedText,
          style: widget.style,
          textAlign: widget.textAlign,
          maxLines: widget.maxLines,
          overflow: widget.overflow,
          textDirection: widget.textDirection,
          textScaleFactor: widget.textScaleFactor,
          strutStyle: widget.strutStyle,
          textWidthBasis: widget.textWidthBasis,
          textHeightBehavior: widget.textHeightBehavior,
          selectionColor: widget.selectionColor,
          softWrap: widget.softWrap,
        );
      },
    );
  }
}

/// AutoTransTextRx - Reactive version that automatically updates when language changes
class AutoTransTextRx extends StatelessWidget {
  final String text;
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
  final String? targetLanguage;
  final bool showLoadingIndicator;
  final Widget? loadingWidget;

  const AutoTransTextRx(
    this.text, {
    super.key,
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
    this.targetLanguage,
    this.showLoadingIndicator = true,
    this.loadingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final controller = Get.find<AutoLanguageController>();

      return FutureBuilder<String>(
        future: controller.translateText(text, targetLanguage: targetLanguage),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              showLoadingIndicator) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                loadingWidget ??
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          style?.color ??
                              Theme.of(context).textTheme.bodyMedium?.color ??
                              Colors.black,
                        ),
                      ),
                    ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    text, // Show original text while loading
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
                  ),
                ),
              ],
            );
          }

          return Text(
            snapshot.data ?? text,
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
    });
  }
}

/// AutoTransRichText - Rich text version with automatic translation
class AutoTransRichText extends StatefulWidget {
  final String text;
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
  final String? targetLanguage;
  final bool showLoadingIndicator;
  final Widget? loadingWidget;

  const AutoTransRichText(
    this.text, {
    super.key,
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
    this.targetLanguage,
    this.showLoadingIndicator = true,
    this.loadingWidget,
  });

  @override
  State<AutoTransRichText> createState() => _AutoTransRichTextState();
}

class _AutoTransRichTextState extends State<AutoTransRichText> {
  String _translatedText = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _translatedText = widget.text;
    _translateText();
  }

  @override
  void didUpdateWidget(AutoTransRichText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text ||
        oldWidget.targetLanguage != widget.targetLanguage) {
      _translateText();
    }
  }

  Future<void> _translateText() async {
    if (widget.text.isEmpty) return;

    try {
      setState(() {
        _isLoading = true;
      });

      final controller = Get.find<AutoLanguageController>();
      final translatedText = await controller.translateText(
        widget.text,
        targetLanguage: widget.targetLanguage,
      );

      if (mounted) {
        setState(() {
          _translatedText = translatedText;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _translatedText = widget.text; // Fallback to original text
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AutoLanguageController>(
      builder: (controller) {
        if (_isLoading && widget.showLoadingIndicator) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.loadingWidget ??
                  SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        widget.style?.color ??
                            Theme.of(context).textTheme.bodyMedium?.color ??
                            Colors.black,
                      ),
                    ),
                  ),
              const SizedBox(width: 8),
              Flexible(
                child: RichText(
                  text: TextSpan(
                    text: widget.text, // Show original text while loading
                    style: widget.style,
                  ),
                  textAlign: widget.textAlign ?? TextAlign.start,
                  textDirection: widget.textDirection,
                  softWrap: widget.softWrap ?? true,
                  overflow: widget.overflow ?? TextOverflow.clip,
                  textScaleFactor: widget.textScaleFactor ?? 1.0,
                  maxLines: widget.maxLines,
                  textWidthBasis:
                      widget.textWidthBasis ?? TextWidthBasis.parent,
                  textHeightBehavior: widget.textHeightBehavior,
                  selectionColor: widget.selectionColor,
                  strutStyle: widget.strutStyle,
                ),
              ),
            ],
          );
        }

        return RichText(
          text: TextSpan(
            text: _translatedText,
            style: widget.style,
          ),
          textAlign: widget.textAlign ?? TextAlign.start,
          textDirection: widget.textDirection,
          softWrap: widget.softWrap ?? true,
          overflow: widget.overflow ?? TextOverflow.clip,
          textScaleFactor: widget.textScaleFactor ?? 1.0,
          maxLines: widget.maxLines,
          textWidthBasis: widget.textWidthBasis ?? TextWidthBasis.parent,
          textHeightBehavior: widget.textHeightBehavior,
          selectionColor: widget.selectionColor,
          strutStyle: widget.strutStyle,
        );
      },
    );
  }
}
