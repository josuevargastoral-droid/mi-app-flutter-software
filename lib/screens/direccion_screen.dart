import 'package:flutter/material.dart';
import 'package:miapp/models/index.dart';
import 'package:miapp/services/data_service.dart';
import 'package:miapp/widgets/info_card.dart';

class DireccionScreen extends StatefulWidget {
  @override
  State<DireccionScreen> createState() => _DireccionScreenState();
}

class _DireccionScreenState extends State<DireccionScreen> {
  late Future<List<Direccion>> futureDirecciones;

  @override
  void initState() {
    super.initState();
    futureDirecciones = DataService.getDirecciones();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabla Dirección'),
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder<List<Direccion>>(
        future: futureDirecciones,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView(
              children: snapshot.data!
                  .map((direccion) {
                    final persona = DataService.getPersonaById(direccion.personaId);
                    return InfoCard(
                      title: direccion.ciudad,
                      subtitle:
                          '${persona?.nombre ?? 'Desconocido'} ${persona?.apellido ?? ''}',
                      description: direccion.direccionCompleta,
                      icon: Icons.location_on,
                      backgroundColor: Colors.orange,
                    );
                  })
                  .toList(),
            );
          }
          return Center(child: Text('No hay datos'));
        },
      ),
    );
  }
}
