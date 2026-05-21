import 'package:flutter/material.dart';
import 'package:practica1/servicios/api_servicios.dart';

class MostrarUsuarios extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ClaseMostrar();
  }
}

class ClaseMostrar extends State<MostrarUsuarios> {
  TextEditingController nuevousuario = TextEditingController();
  TextEditingController nuevopassword = TextEditingController();
  String resultado = "";
  String actualizar = "";

  List usuarios = [];

  void initState() {
    super.initState();
    CargarDatos();
  }

  void CargarDatos() async {
    var datos = await ApiServicios.Datos();
    setState(() {
      usuarios = datos;
      print(usuarios);
    });
  }

  void agregarusuario() async {
    String u = nuevousuario.text;
    String p = nuevopassword.text;
    if (u.isNotEmpty && p.isNotEmpty) {
      var res = await ApiServicios.insertar(u, p);
      setState(() => resultado = res);
      Navigator.pop(context);
      CargarDatos();
      nuevousuario.clear();
      nuevopassword.clear();
      MostrarDialog("Agregar", "Usuario agregado exitosamente");
    } else {
      print("faltan datos por llenar");
      MostrarDialog("Agregar", "Faltan datos por llenar");
    }
  }

  void MostrarDialog(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(titulo),
          content: Text(mensaje),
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

  void agregar() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Agregar un Nuevo Usuario"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nuevousuario,
                decoration: InputDecoration(
                  labelText: "Usuario",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: nuevopassword,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text("Cancelar"),
            ),
            ElevatedButton(onPressed: agregarusuario, child: Text("Aceptar")),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mostrar Usuarios"),
        backgroundColor: const Color.fromARGB(255, 164, 18, 197),
      ),
      body: usuarios.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: usuarios.length,
              itemBuilder: (context, index) {
                color:
                const Color.fromARGB(255, 226, 173, 238);
                var u = usuarios[index];
                print(u);
                return Card(
                  child: ListTile(
                    title: Text(u[1]),
                    subtitle: Text("ID: ${u[0]}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () async {
                            TextEditingController Nuevousuario =
                                TextEditingController(text: u[1]);
                            TextEditingController Nuevopassword =
                                TextEditingController(text: u[2]);
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text("Actualizar Usuario"),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextField(
                                        controller: Nuevousuario,
                                        decoration: InputDecoration(
                                          labelText: "Usuario",
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      TextField(
                                        controller: Nuevopassword,
                                        decoration: InputDecoration(
                                          labelText: "Password",
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Nuevousuario.clear();
                                        Nuevopassword.clear();
                                      },
                                      child: Text("Cancelar"),
                                    ),
                                    ElevatedButton(
                                      onPressed: () async {
                                        await ApiServicios.actualizar(
                                          int.parse(u[0]),
                                          Nuevousuario.text,
                                          Nuevopassword.text,
                                        );
                                        CargarDatos();
                                        Navigator.pop(context);
                                        Nuevousuario.clear();
                                        Nuevopassword.clear();
                                      },
                                      child: Text("Actualizar"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: Icon(
                            Icons.edit,
                            color: const Color.fromARGB(255, 51, 243, 33),
                          ),
                        ),
                        IconButton(
                          onPressed: () async {
                            await ApiServicios.eliminar(int.parse(u[0]));
                            CargarDatos();
                          },
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: agregar,
        child: Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 200, 157, 208),
      ),
    );
  }
}
