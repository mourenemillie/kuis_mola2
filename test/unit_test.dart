import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  test('formatSalam mengembalikan Halo, nama untuk input normal', () {
    expect(formatSalam('Hasna'), 'Halo, Hasna');
  });

  test('formatSalam melempar ArgumentError jika input kosong', () {
    expect(() => formatSalam(''), throwsArgumentError);
  });
}