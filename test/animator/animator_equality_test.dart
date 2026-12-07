// Non-const instances on purpose: equality must not depend on identity.
// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:polyline_animation_plus/polyline_animation_plus.dart';

import '../test_colors.dart';

void main() {
  group('PolylineAnimator equality', () {
    test('differs when delayStart changes', () {
      const a = FadeInProgressiveAnimator(delayStart: Duration(seconds: 1));
      const b = FadeInProgressiveAnimator(delayStart: Duration(seconds: 2));
      expect(a, isNot(b));
    });

    test('differs when delayEnd changes', () {
      const a = FadeInProgressiveAnimator(delayEnd: Duration(seconds: 1));
      const b = FadeInProgressiveAnimator(delayEnd: Duration(seconds: 2));
      expect(a, isNot(b));
    });

    test('equal animators share the hash code', () {
      const a = FadeInProgressiveAnimator(delayStart: Duration(seconds: 1));
      const b = FadeInProgressiveAnimator(delayStart: Duration(seconds: 1));
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });
  });

  group('ColorTransitionAnimation equality', () {
    test('differs when colors change', () {
      const a =
          ColorTransitionAnimation(colors: [TestColors.red, TestColors.blue]);
      const b =
          ColorTransitionAnimation(colors: [TestColors.red, TestColors.green]);
      expect(a, isNot(b));
    });

    test('equal colors give equal animators and hash codes', () {
      final a =
          ColorTransitionAnimation(colors: [TestColors.red, TestColors.blue]);
      final b =
          ColorTransitionAnimation(colors: [TestColors.red, TestColors.blue]);
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });
  });
}
