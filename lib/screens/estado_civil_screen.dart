import 'package:flutter/material.dart';
import 'package:miapp/models/index.dart';
import 'package:miapp/services/data_service.dart';
import 'package:miapp/widgets/info_card.dart';

class EstadoCivilScreen extends StatefulWidget {
  @override
  State<EstadoCivilScreen> createState() => _EstadoCivilScreenState();
}

class _EstadoCivilScreenState extends State<EstadoCivilScreen> {
  late Future<List<EstadoCivil>> futureEstadosCiviles;

  @override
  void initState() {
    super.initState();
    futureEstadosCiviles = DataService.getEstadosCiviles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabla Estado Civil'),
        backgroundColor: Colors.purple,
      ),
      body: FutureBuilder<List<EstadoCivil>>(
        future: futureEstadosCiviles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView(
              children: snapshot.data!
                  .map(
                    (estadoCivil) => InfoCard(
                      title: estadoCivil.nombre,
                      subtitle: 'ID: ${estadoCivil.id}',
                      description: estadoCivil.descripcion,
                      icon: Icons.favorite,
                      backgroundColor: Colors.purple,
                    ),
                  )
                  .toList(),
            );
          }
          return Center(child: Text('No hay datos'));
        },
      ),
    );
  }
}
