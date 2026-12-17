import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/utils/validators.dart';

void main() {
  group('email', () {
    test('acepta un correo válido', () {
      expect(Validators.email(' ana@nexus.app '), isNull);
    });
    test('pide el correo si está vacío', () {
      expect(Validators.email(''), 'Escribe tu correo');
    });
    test('rechaza un correo mal escrito o demasiado largo', () {
      expect(Validators.email('ana@nexus'), isNotNull);
      expect(Validators.email('${'a' * 250}@nexus.app'), isNotNull);
    });
  });

  group('password', () {
    test('exige entre 8 y 128 caracteres', () {
      expect(Validators.password('1234567'), isNotNull);
      expect(Validators.password('12345678'), isNull);
      expect(Validators.password('x' * 128), isNull);
      expect(Validators.password('x' * 129), isNotNull);
    });
  });

  group('username', () {
    test('sigue las reglas del servidor', () {
      expect(Validators.username('ana.perez_1'), isNull);
      expect(Validators.username('an'), isNotNull);
      expect(Validators.username('a' * 31), isNotNull);
      expect(Validators.username('ana pérez'), isNotNull);
    });
  });

  test('required usa el nombre del campo', () {
    expect(Validators.required('  ', fieldName: 'tu nombre'), 'Escribe tu nombre');
    expect(Validators.required('x'), isNull);
  });
}
