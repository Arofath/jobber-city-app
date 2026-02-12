import 'package:flutter/widgets.dart';

extension PaddingX on Widget {
  Widget withPadding([EdgeInsets padding = const EdgeInsets.all(16)]) {
    return Padding(padding: padding, child: this);
  }
}
