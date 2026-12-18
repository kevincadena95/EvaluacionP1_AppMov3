import 'package:evaluacionp1_appmov3/screens/Screen1.dart';
import 'package:evaluacionp1_appmov3/screens/Screen2.dart';
import 'package:evaluacionp1_appmov3/screens/Screen3.dart';
import 'package:material_ui/material_ui.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Column(
              children: [
                Text("¡Bienvenido!"),

                IconButton(
                  icon: Icon(Icons.info),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text("Ejercicios de Programación"),
                        content: Text(
                          "Programador: Kevin Cadena\nCarrera: Desarrollo de Software \n Insituto: ITSQMET",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("Cerrar"),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                Image.asset('lib/assets/images/imagen.png', width: 100),
              ],
            ),
          ),

          ListTile(
            title: Text("Home"),
            onTap: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),

          ListTile(
            title: Text("Ventana 1"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Ejercicio1()),
              );
            },
          ),

          ListTile(
            title: Text("Ventana 2"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Ejercicio2()),
              );
            },
          ),

          ListTile(
            title: Text("Ventana 3"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Ejercicio3()),
              );
            },
          ),
        ],
      ),
    );
  }
}
