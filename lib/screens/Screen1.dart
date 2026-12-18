import 'package:evaluacionp1_appmov3/navigations/MyDrawer.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    home: Ejercicio1(),
  ));
}

class Ejercicio1 extends StatelessWidget {
  const Ejercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: Text("Ventana 1")),
      body: formulario(context),
    );
  }
}

Widget formulario(context) {
  TextEditingController _distancia = TextEditingController();
  TextEditingController _eficiencia = TextEditingController();
  TextEditingController _precioLitro = TextEditingController();
  TextEditingController _nPeajes = TextEditingController();
  TextEditingController _cPeajes = TextEditingController();
  TextEditingController _npasajeros = TextEditingController();
  TextEditingController _idayvuelta = TextEditingController();

return SingleChildScrollView(

    child: Column(
      children: [

        Text("Calcular el costo de un viaje en auto, incluyendo combustible y peajes, y cuánto debe pagar cada pasajero"),

        TextField(
          controller: _distancia,
          decoration: InputDecoration(
            labelText: "Ingrese la distancia de ida (km).",
          ),
        ),

        TextField(
          controller: _eficiencia,
          decoration: InputDecoration(
            labelText: "Ingrese la eficiencia del auto (km/litro)",
          ),
        ),

        TextField(
          controller: _precioLitro,
          decoration: InputDecoration(
            labelText: "Ingrese el precio por litro",
          ),
        ),

        TextField(
          controller: _nPeajes,
          decoration: InputDecoration(
            labelText: "Ingrese el número de peajes",
          ),
        ),

        TextField(
          controller: _cPeajes,
          decoration: InputDecoration(
            labelText: "Ingrese el costo por peaje",
          ),
        ),

        TextField(
          controller: _npasajeros,
          decoration: InputDecoration(
            labelText: "Ingrese el número de pasajeros",
          ),
        ),

        TextField(
          controller: _idayvuelta,
          decoration: InputDecoration(
            labelText: "¿Ida y vuelta? (si o no)",
          ),
        ),

        ElevatedButton(
          onPressed: () => calcular(
            _distancia.text="",
            _eficiencia.text="",
            _precioLitro.text="",
            _nPeajes.text="",
            _cPeajes.text="",
            _npasajeros.text="",
            _idayvuelta.text="",
            context,
          ),
          child: Text("Calcular"),
        ),

      ],
    ),
  );
}

void calcular(distancia,eficiencia,precioLitro,nPeajes,cPeajes,nPasajeros,idaVuelta,context,) {

  double distanciaF = double.parse(distancia);
  double eficienciaF = double.parse(eficiencia);
  double precioLF = double.parse(precioLitro);
  int peajesF = int.parse(nPeajes);
  double costoPeajeF = double.parse(cPeajes);
  int pasajerosF = int.parse(nPasajeros);
  
  double distanciaTotal = distanciaF;
  if (idaVuelta.toLowerCase() == "si") {
    distanciaTotal = distanciaF * 2;
    peajesF = peajesF * 2;
  }

  double litros = distanciaTotal / eficienciaF;
  double costoCombus = litros * precioLF;
  double costoPeajes = peajesF*costoPeajeF;

  double costoTotal = costoCombus + costoPeajes;
  double cuota = costoTotal* pasajerosF;

showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Total"),
      content: Text(
        "Litros: \$${litros} \nCosto de combustible: \$${costoCombus.toStringAsFixed(2)} \nCosto de peajes: \$${costoPeajes.toStringAsFixed(2)} \nCosto Total: \$${costoTotal.toStringAsFixed(2)} \nCuota por persona.  \$${cuota.toStringAsFixed(2)}"
      ),
    ),
  );
}