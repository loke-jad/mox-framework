import 'package:flutter_test/flutter_test.dart';
import 'package:mox_bond/service.dart';

void main() {
  group('LocalMoxService', () {
    late LocalMoxService service;

    setUp(() {
      service = LocalMoxService();
    });

    test('issueToken generates properly formatted token', () async {
      final token = await service.issueToken(seed: 123, name: 'Alice');
      expect(token, startsWith('MOX·'));
      final parts = token.split('·');
      expect(parts.length, 4);
      expect(parts[1].length, 4);
      expect(parts[2].length, 4);
      expect(parts[3].length, 4);
    });

    test('issueToken uses secure random and is non-deterministic', () async {
      final token1 = await service.issueToken(seed: 42, name: 'Bob');
      final token2 = await service.issueToken(seed: 42, name: 'Bob');

      // With Random.secure(), even identical inputs should produce different outputs.
      expect(token1, isNot(equals(token2)));
    });
  });
}
