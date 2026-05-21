import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiServicios {
  static const String Baseurl = "http://10.0.2.2:8000";

  static Future insertar(String usuario, String password) async {
    var url = Uri.parse(
      "$Baseurl/insertar.php?usuario=$usuario&contrasenia=$password",
    );
    var respuesta = await http.get(url);
    return respuesta.body;
  }

  static Future eliminar(int id) async {
    var url = Uri.parse("$Baseurl/eliminar.php?id=$id");
    var respuesta = await http.get(url);
    return respuesta.body;
  }

  static Future modificarusuario(
    int id,
    String usuario,
    String password,
  ) async {
    var url = Uri.parse(
      "$Baseurl/modificar.php?id=$id&usuario=$usuario&password=$password",
    );
    var respuesta = await http.get(url);
    return respuesta.body;
  }

  static Future actualizar(int id, String usuario, String password) async {
    var url = Uri.parse(
      "$Baseurl/modificar.php?id=$id&usuario=$usuario&password=$password",
    );
    var respuesta = await http.get(url);
    return respuesta.body;
  }

  static Future Datos() async {
    var url = Uri.parse("$Baseurl/datos.php");
    var respuesta = await http.get(url);
    return jsonDecode(respuesta.body);
  }
}
