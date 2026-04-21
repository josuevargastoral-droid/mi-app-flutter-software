import 'package:flutter/material.dart';
import 'package:miapp/models/index.dart';
import 'package:miapp/services/data_service.dart';
import 'package:miapp/widgets/info_card.dart';

class PersonaScreen extends StatefulWidget {
  @override
  State<PersonaScreen> createState() => _PersonaScreenState();
}

class _PersonaScreenState extends State<PersonaScreen> {
  late Future<List<Persona>> futurePersonas;

  @override
  void initState() {
    super.initState();
    futurePersonas = DataService.getPersonas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabla Persona'),
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder<List<Persona>>(
        future: futurePersonas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView(
              children: snapshot.data!
                  .map(
                    (persona) => InfoCard(
                      title: '${persona.nombre} ${persona.apellido}',
                      subtitle: 'Cédula: ${persona.cedula}',
                      description:
                          '${persona.email}\nNacimiento: ${persona.fechaNacimiento.toString().split(' ')[0]}',
                      icon: Icons.person_outline,
                      backgroundColor: Colors.green,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${persona.nombre} ${persona.apellido}',
                            ),
                          ),
                        );
                      },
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
