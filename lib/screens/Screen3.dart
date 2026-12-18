import 'package:evaluacionp1_appmov3/navigations/MyDrawer.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    home: Ejercicio3(),
  ));
}

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
    );
  }
}