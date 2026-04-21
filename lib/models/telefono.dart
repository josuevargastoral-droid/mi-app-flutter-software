// Modelo para la tabla TELÉFONO
class Telefono {
  final int id;
  final int personaId;
  final String tipo; // Celular, Fijo, Comercial, etc.
  final String numero;
  final String extension;
  final bool principal;

  Telefono({
    required this.id,
    required this.personaId,
    required this.tipo,
    required this.numero,
    required this.extension,
    required this.principal,
  });

  factory Telefono.fromJson(Map<String, dynamic> json) {
    return Telefono(
      id: json['id'],
      personaId: json['personaId'],
      tipo: json['tipo'],
      numero: json['numero'],
      extension: json['extension'] ?? '',
      principal: json['principal'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'personaId': personaId,
      'tipo': tipo,
      'numero': numero,
      'extension': extension,
      'principal': principal,
    };
  }
}
