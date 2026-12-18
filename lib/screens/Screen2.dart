
import 'package:evaluacionp1_appmov3/navigations/MyDrawer.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(home: Ejercicio2()));
}

class Ejercicio2 extends StatelessWidget {
  const Ejercicio2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: Text("Ventana 2")),
      body: formulario(context),
    );
  }
}
Widget formulario(context) {
  TextEditingController _salarioBM = TextEditingController();
  TextEditingController _pais = TextEditingController();

  return SingleChildScrollView(
    child: Column(
      children: [
        Text(
          "Calcular el salario neto mensual aplicando seguro social según el país y un impuesto por tramos.",
        ),

        TextField(
          controller: _salarioBM,
          decoration: InputDecoration(
            labelText: "Ingrese el salario bruto mensual",
          ),
        ),

        TextField(
          controller: _pais,
          decoration: InputDecoration(labelText: "Ingrese el pais"),
        ),

        ElevatedButton(
          onPressed: () => calcular(_salarioBM.text, _pais.text, context),
          child: Text("Calcular"),
        ),
      ],
    ),
  );
}

void calcular(salarioBM, pais, context) {
  double bruto = double.parse(salarioBM);
  String paisSelec = pais;

  double seguroSocial = 0;

  if (paisSelec.toLowerCase() == "España") {
    seguroSocial = 0.06;
  } else if (paisSelec.toLowerCase() == "México") {
    seguroSocial = 0.03;
  } else if (paisSelec.toLowerCase() == "Argentina ") {
    seguroSocial = 0.11;
  } else if (paisSelec.toLowerCase() == "Colombia ") {
    seguroSocial = 0.08;
  }

  double baseImponible = bruto - seguroSocial;

  double impuesto = 0;
  if (baseImponible <= 1000) {
    impuesto = 0;
  } else if (baseImponible <= 3000) {
    impuesto = (baseImponible - 1000) * 0.10;
  } else {
    impuesto = 200 + (baseImponible - 3000) * 0.20;
  }

  double neto = bruto - seguroSocial - impuesto;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Total"),
      content: Text(
        "Seguro social: \$${seguroSocial.toStringAsFixed(2)} \nBase imponible: \$${baseImponible.toStringAsFixed(2)} \nImpuesto: \$${impuesto.toStringAsFixed(2)} \nSalario Neto: \$${neto.toStringAsFixed(2)}",
      ),
    ),
  );
}
