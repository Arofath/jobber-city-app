import 'dart:io';

import 'package:flutter/material.dart';

class DynamicImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;
  final Widget? placeholder;

  const DynamicImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 8.0, // កំណត់ភាពកោងនៃរូបភាពលំនាំដើម
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    // រូបតំណាងពេលអត់មានរូបភាព ឬរូបភាពខូច
    final fallback =
        placeholder ??
        Icon(
          Icons.business_rounded,
          color: Colors.grey,
          size: (width ?? 40) * 0.5,
        );

    // 🌟 លក្ខខណ្ឌបែងចែកប្រភេទរូបភាព (Network, Asset, File)
    if (path.trim().isEmpty) {
      imageWidget = fallback;
    } else if (path.startsWith('http') || path.startsWith('https')) {
      imageWidget = Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => fallback,
      );
    } else if (path.startsWith('assets/')) {
      imageWidget = Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => fallback,
      );
    } else {
      imageWidget = Image.file(
        File(path),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => fallback,
      );
    }

    // រុំជាមួយ ClipRRect ដើម្បីអាចធ្វើឱ្យរូបកោងស្អាត
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(width: width, height: height, child: imageWidget),
    );
  }
}
