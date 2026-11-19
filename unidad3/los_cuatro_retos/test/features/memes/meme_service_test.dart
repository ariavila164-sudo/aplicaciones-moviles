import 'package:flutter_test/flutter_test.dart';
import 'package:los_cuatro_retos/features/memes/meme_service.dart';

void main() {
  group('buildCataasUrl', () {
    test('codifica la frase y agrega los parámetros visuales', () {
      final url = buildCataasUrl(
        text: 'Hola mundo!',
        filter: 'mono',
        cacheBuster: 123,
      );
      final uri = Uri.parse(url);

      expect(uri.host, 'cataas.com');
      expect(uri.path, '/cat/says/Hola%20mundo!');
      expect(uri.queryParameters['fontSize'], '44');
      expect(uri.queryParameters['fontColor'], 'white');
      expect(uri.queryParameters['filter'], 'mono');
      expect(uri.queryParameters['_'], '123');
    });

    test('usa una frase por defecto cuando el texto está vacío', () {
      final url = buildCataasUrl(text: '   ', cacheBuster: 1);
      final uri = Uri.parse(url);

      expect(uri.path, '/cat/says/Los%20cuatro%20retos');
      expect(uri.queryParameters.containsKey('filter'), isFalse);
    });
  });
}
