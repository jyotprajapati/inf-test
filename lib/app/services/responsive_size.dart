import 'package:flutter/material.dart';
import 'package:get/get.dart';

extension ResponsiveSize on num {
  static double get _scaledWidth {
    final width = Get.width;
    return width.clamp(320.0, 420.0);
  }

  double get h => this * Get.height / 100;
  double get w => this * Get.width / 100;
  double get ksp => this * (_scaledWidth / 3) / 100;
  double get kh => (this * Get.height * 0.123) / 100;
  double get kw => (this * Get.width * 0.266) / 100;

  Widget get kheightBox => SizedBox(height: kh);
  Widget get kwidthBox => SizedBox(width: kw);
}
