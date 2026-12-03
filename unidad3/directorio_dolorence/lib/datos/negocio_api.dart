import 'dart:convert';

import 'package:http/http.dart' as http;

import '../dominio/excepciones.dart';
import '../dominio/negocio.dart';

/// Cliente HTTP del directorio. La URL base se inyecta para poder probar
/// con un [MockClient] sin levantar el servidor.
class NegociosApi {
  NegociosApi(this._cliente, this._baseUrl);

  final http.Client _cliente;
  final String _baseUrl;

  Future<List<Negocio>> listar() async {
    try {
      final respuesta = await _cliente.get(Uri.parse('$_baseUrl/negocios'));
      if (respuesta.statusCode != 200) {
        throw ErrorServidorException(respuesta.statusCode);
      }
      final datos = jsonDecode(respuesta.body);
      if (datos is! List) throw RespuestaInvalidaException();
      return datos
          .map((e) => Negocio.desdeJson(e as Map<String, dynamic>))
          .toList();
    } on ErrorServidorException {
      rethrow;
    } on RespuestaInvalidaException {
      rethrow;
    } catch (_) {
      throw SinConexionException();
    }
  }
}
