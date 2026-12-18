import 'package:evaluacionp1_appmov3/navigations/MyDrawer.dart';
import 'package:material_ui/material_ui.dart';


void main() {
  runApp(const AppNav());
}

class AppNav extends StatelessWidget {
  const AppNav({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      drawer: MyDrawer(),
      body: Center(
        child: Text("Pantalla principal"),
      ),
    );
  }
}