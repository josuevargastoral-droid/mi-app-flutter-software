import 'package:flutter/material.dart';
import 'sexo_screen.dart';
import 'persona_screen.dart';
import 'direccion_screen.dart';
import 'telefono_screen.dart';
import 'estado_civil_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Primera Aplicación Móvil - Flutter'),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo.shade300, Colors.indigo.shade50],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 16),
            Text(
              'Tablas Disponibles',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade900,
              ),
            ),
            SizedBox(height: 24),
            _buildTableButton(
              context,
              'Sexo',
              'Visualizar tabla de géneros',
              Icons.wc,
              Colors.blue,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SexoScreen()),
              ),
            ),
            _buildTableButton(
              context,
              'Persona',
              'Visualizar información de personas',
              Icons.person,
              Colors.green,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PersonaScreen()),
              ),
            ),
            _buildTableButton(
              context,
              'Dirección',
              'Visualizar direcciones de personas',
              Icons.location_on,
              Colors.orange,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DireccionScreen()),
              ),
            ),
            _buildTableButton(
              context,
              'Teléfono',
              'Visualizar números telefónicos',
              Icons.phone,
              Colors.red,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TelefonoScreen()),
              ),
            ),
            _buildTableButton(
              context,
              'Estado Civil',
              'Visualizar estados civiles',
              Icons.favorite,
              Colors.purple,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EstadoCivilScreen()),
              ),
            ),
            SizedBox(height: 32),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Información de la Aplicación',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Actividad B21: Mi primera aplicación móvil con Flutter',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Periodo Académico: 2S 2025',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Programa: Tecnologías de la Información',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Versión: 1.0.0',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableButton(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(description),
        trailing: Icon(Icons.arrow_forward, color: color),
        onTap: onPressed,
      ),
    );
  }
}
