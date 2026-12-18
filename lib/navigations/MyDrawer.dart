import 'package:evaluacionp1_appmov3/main.dart';
import 'package:evaluacionp1_appmov3/screens/Screen1.dart';
import 'package:evaluacionp1_appmov3/screens/Screen2.dart';

import 'package:evaluacionp1_appmov3/screens/Screen3.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  return runApp(MyDrawer());
}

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
                
                Text("Seleccione el Ejercicio"),
                
              ],
            ),
          ),

          ListTile(
            title: Text("Home"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AppNav()),
              );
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