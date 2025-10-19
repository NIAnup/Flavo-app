import 'package:flutter/material.dart';
import '../../core/style/text_style.dart';

class SmallButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final IconData? icon;

  const SmallButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        textStyle: AppTextStyle.pRegular.copyWith(fontSize: 14.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16.0),
            const SizedBox(width: 8.0),
          ],
          Text(text),
        ],
      ),
    );
  }
}
