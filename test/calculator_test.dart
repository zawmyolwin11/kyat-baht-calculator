import 'package:flutter_test/flutter_test.dart';
import 'package:kyat_baht_calculator/main.dart';

void main() {
  test('baht to kyat multiplies by rate', () {
    expect(convert(100, 130, bahtToKyat: true), 13000);
  });

  test('kyat to baht divides by rate', () {
    expect(convert(13000, 130, bahtToKyat: false), 100);
  });

  test('invalid input returns zero', () {
    expect(convert(0, 130, bahtToKyat: true), 0);
    expect(convert(100, 0, bahtToKyat: true), 0);
  });

  test('formatMoney adds thousand separators', () {
    expect(formatMoney(13000), '13,000');
  });
}
