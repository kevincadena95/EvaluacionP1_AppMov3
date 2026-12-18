import 'dart:convert';

import 'package:evaluacionp1_appmov3/navigations/MyDrawer.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(home: Ejercicio3()));
}

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(),
      body: Column(
        children: [
          Text("Peliculas"),
          Expanded(child: lista()),
        ],
      ),
    );
  }
}

//Leer Json estatico
Future<List> leerPeliculas(String url) async {
  final respuesta = await http.get(Uri.parse(url));

  return json.decode(respuesta.body)['peliculas'];
}

//Widget Lista
Widget lista() {
  String url = "https://jritsqmet.github.io/web-api/peliculas3.json";

  return FutureBuilder(
    future: leerPeliculas(url),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        
        final data = snapshot.data!;

        data.sort(
              (a, b) =>
                  (b['valoracion'] as num).compareTo(a['valoracion'] as num),
            );

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {

            final pelicula = data[index];

            return Card(
              child: ListTile(

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, color: Colors.yellow),
                    Text('${pelicula['valoracion']}'),
                  ],
                ),

                title: Text(pelicula['titulo']),
                leading: Text(
                  "Año: ${pelicula['anio']} \n Director: ${pelicula['director']} \n Precio: ${pelicula['precio']['real']} ",
                ),
                subtitle: Image.network(
                  pelicula['imagen'],
                  width: 300,
                  height: 300,
                ),

                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      content: Text(
                        "Descripción: ${pelicula['descripcion']}\n Géneros: ${pelicula['genero']}\n"
                        "Opiniones positivas:\n"
                        "Usuario: ${pelicula['opiniones']['opiniones_positivas']['detalles'][0]['detalles_usuario']['usuario']}\n"
                        "Puntuacion: ${pelicula['opiniones']['opiniones_positivas']['detalles'][0]['detalles_usuario']['puntuacion']}",
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      } else {
        return CircularProgressIndicator();
      }
    },
  );
}
