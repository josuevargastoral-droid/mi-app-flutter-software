import 'package:flutter/material.dart';
import 'package:miapp/models/index.dart';
import 'package:miapp/services/data_service.dart';
import 'package:miapp/widgets/info_card.dart';

class TelefonoScreen extends StatefulWidget {
  @override
  State<TelefonoScreen> createState() => _TelefonoScreenState();
}

class _TelefonoScreenState extends State<TelefonoScreen> {
  late Future<List<Telefono>> futureTelefonos;

  @override
  void initState() {
    super.initState();
    futureTelefonos = DataService.getTelefonos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabla Teléfono'),
        backgroundColor: Colors.red,
      ),
      body: FutureBuilder<List<Telefono>>(
        future: futureTelefonos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView(
              children: snapshot.data!
                  .map((telefono) {
                    final persona =
                        DataService.getPersonaById(telefono.personaId);
                    return InfoCard(
                      title: telefono.numero,
                      subtitle:
                          '${persona?.nombre ?? 'Desconocido'} - ${telefono.tipo}',
                      description:
                          'Principal: ${telefono.principal ? 'Sí' : 'No'}${telefono.extension.isNotEmpty ? ' | Ext: ${telefono.extension}' : ''}',
                      icon: Icons.phone,
                      backgroundColor: Colors.red,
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
