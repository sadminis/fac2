import 'package:fac/uuid_factory.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('App UUID is valid', () {
    final uuid = UuidFactory.generateUuid();
    expect(uuid.length, 36);
  });
}

