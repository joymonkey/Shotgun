import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shotgun/config/state_plate_styles.dart';
import 'package:shotgun/config/state_rules.dart';

void main() {
  group('State License Plate Styles', () {
    test('Every supported US state + DC has a dedicated plate style', () {
      expect(statePlateStyles.length, equals(51));
      for (final code in supportedStates.keys) {
        expect(statePlateStyles.containsKey(code), isTrue,
            reason: 'Missing plate style for $code');
      }
    });

    test('Iconic state plates match expected colors', () {
      final ma = getStatePlateStyle('MA');
      expect(ma.textColor, equals(const Color(0xFFE03131)));

      final vt = getStatePlateStyle('VT');
      expect(vt.backgroundColor, equals(const Color(0xFF166534)));
      expect(vt.textColor, equals(Colors.white));

      final ny = getStatePlateStyle('NY');
      expect(ny.backgroundColor, equals(const Color(0xFFF5B700)));
      expect(ny.textColor, equals(const Color(0xFF111827)));
    });
  });
}
