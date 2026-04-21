// Modelo para la tabla ESTADO CIVIL
class EstadoCivil {
  final int id;
  final String nombre;
  final String descripcion;

  EstadoCivil({
    required this.id,
    required this.nombre,
    required this.descripcion,
  });

  factory EstadoCivil.fromJson(Map<String, dynamic> json) {
    return EstadoCivil(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
    };
  }
}
