import 'package:flutter/material.dart';
import 'package:practica1/servicios/api_servicios.dart';
import 'package:practica1/widget/mostrar.dart';

class Inicio extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Inicio> {
  TextEditingController id = TextEditingController();
  TextEditingController usuario = TextEditingController();
  TextEditingController password = TextEditingController();
  String resultado = "";
  void guardarusuario() async {
    String u = usuario.text;
    String p = password.text;
    if (u.isNotEmpty && p.isNotEmpty) {
      var res = await ApiServicios.insertar(u, p);
      setState(() => resultado = res);
    } else {
      print("faltan datos por llenar");
      MostrarDialog('Agregar', 'Faltan datos por llenar');
    }
  }

  void modificarusuario() async {
    String i = id.text;
    String u = usuario.text;
    String p = password.text;
    if (i.isNotEmpty && u.isNotEmpty && p.isNotEmpty) {
      int id = int.tryParse(i) ?? 0;
      var res = await ApiServicios.modificarusuario(id, u, p);
      setState(() => resultado = res);
    } else {
      print("faltan datos por llenar");
      MostrarDialog('Modificar', 'Faltan datos por llenar para modificar');
    }
  }

  void eliminiarusuario() async {
    String i = id.text;
    if (i.isNotEmpty) {
      int id = int.tryParse(i.toString()) ?? 0;
      var res = await ApiServicios.eliminar(id);
      setState(() => resultado = res);
    } else {
      print("faltan datos por llenar para eliminar");
      MostrarDialog('Eliminar', 'Faltan datos por llenar para eliminar');
    }
  }

  void MostrarDialog(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("$titulo"),
          content: Text("$mensaje"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text("Aceptar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("UNA NUEVA APLICACION"),
        backgroundColor: const Color.fromARGB(255, 164, 18, 197),
      ),
      body: Center(
        child: Card(
          margin: EdgeInsets.all(20),
          color: const Color.fromARGB(255, 217, 144, 237),
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: id,
                  style: TextStyle(fontStyle: FontStyle.italic),
                  decoration: InputDecoration(
                    labelText: "ID",
                    hintText: "Ingrese el ID del usuario",
                    prefixIcon: Icon(Icons.numbers),
                  ),
                ),
                TextField(
                  controller: usuario,
                  style: TextStyle(fontStyle: FontStyle.italic),
                  decoration: InputDecoration(
                    labelText: "Usuario",
                    hintText: "Ingrese su usuario",
                    prefixIcon: Icon(Icons.account_circle),
                  ),
                ),
                TextField(
                  controller: password,
                  style: TextStyle(fontStyle: FontStyle.italic),
                  decoration: InputDecoration(
                    labelText: "password",
                    hintText: "Ingrese su password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: guardarusuario,
                          child: Text("Guardar"),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: modificarusuario,
                          child: Text("Modificar"),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MostrarUsuarios(),
                              ),
                            );
                          },
                          child: Text("Mostrar usuarios"),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: eliminiarusuario,
                          child: Text("Eliminar"),
                        ),
                      ),
                      Text('Resultado: $resultado'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
