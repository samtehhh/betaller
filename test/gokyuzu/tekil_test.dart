import 'package:boyuzatma_app/gokyuzu/dil/ceviri.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('İngilizcede sayı 1 ise ad tekil okunur', () {
    expect(doldur('en', '{0} readings so far', [1]), '1 reading so far');
    expect(doldur('en', '{0} readings so far', [12]), '12 readings so far');
    expect(doldur('en', '{0} days in a row', [1]), '1 day in a row');
    expect(doldur('en', '{0} days in a row', [0]), '0 days in a row');
    expect(doldur('en', '{0} moves, {1} min', [4, 1]), '4 moves, 1 min');
    expect(doldur('en', '{0} moves on {1} days', [3, 1]), '3 moves on 1 day');
  });
}
