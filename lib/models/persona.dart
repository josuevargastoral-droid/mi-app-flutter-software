// Modelo para la tabla PERSONA
class Persona {
  final int id;
  final String nombre;
  final String apellido;
  final String cedula;
  final int sexoId;
  final String email;
  final DateTime fechaNacimiento;

  Persona({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.cedula,
    required this.sexoId,
    required this.email,
    required this.fechaNacimiento,
  });

  factory Persona.fromJson(Map<String, dynamic> json) {
    return Persona(
      id: json['id'],
      nombre: json['nombre'] ?? 'Sin nombre',
      apellido: json['apellido'] ?? 'Sin apellido',
      cedula: json['cedula'] ?? 'Sin cédula',
      sexoId: json['sexoId'] ?? 1,
      email: json['email'] ?? 'Sin email',
      fechaNacimiento: json['fechaNacimiento'] != null
          ? DateTime.parse(json['fechaNacimiento'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'apellido': apellido,
      'cedula': cedula,
      'sexoId': sexoId,
      'email': email,
      'fechaNacimiento': fechaNacimiento.toIso8601String(),
    };
  }
}
