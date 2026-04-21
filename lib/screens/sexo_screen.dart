import 'package:flutter/material.dart';
import 'package:miapp/models/index.dart';
import 'package:miapp/services/data_service.dart';
import 'package:miapp/widgets/info_card.dart';

class SexoScreen extends StatefulWidget {
  @override
  State<SexoScreen> createState() => _SexoScreenState();
}

class _SexoScreenState extends State<SexoScreen> {
  late Future<List<Sexo>> futureSexos;

  @override
  void initState() {
    super.initState();
    futureSexos = DataService.getSexos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tabla Sexo'), backgroundColor: Colors.blue),
      body: FutureBuilder<List<Sexo>>(
        future: futureSexos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView(
              children: snapshot.data!
                  .map(
                    (sexo) => InfoCard(
                      title: sexo.nombre,
                      subtitle: 'ID: ${sexo.id}',
                      description: sexo.descripcion,
                      icon: Icons.person,
                      backgroundColor: Colors.blue,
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
