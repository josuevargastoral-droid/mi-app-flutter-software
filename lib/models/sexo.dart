// Modelo para la tabla SEXO
class Sexo {
  final int id;
  final String nombre;
  final String descripcion;

  Sexo({
    required this.id,
    required this.nombre,
    required this.descripcion,
  });

  factory Sexo.fromJson(Map<String, dynamic> json) {
    return Sexo(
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
