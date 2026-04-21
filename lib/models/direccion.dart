// Modelo para la tabla DIRECCIÓN
class Direccion {
  final int id;
  final int personaId;
  final String calle;
  final String numero;
  final String ciudad;
  final String provincia;
  final String codigoPostal;
  final String pais;

  Direccion({
    required this.id,
    required this.personaId,
    required this.calle,
    required this.numero,
    required this.ciudad,
    required this.provincia,
    required this.codigoPostal,
    required this.pais,
  });

  factory Direccion.fromJson(Map<String, dynamic> json) {
    return Direccion(
      id: json['id'],
      personaId: json['personaId'],
      calle: json['calle'],
      numero: json['numero'],
      ciudad: json['ciudad'],
      provincia: json['provincia'],
      codigoPostal: json['codigoPostal'],
      pais: json['pais'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'personaId': personaId,
      'calle': calle,
      'numero': numero,
      'ciudad': ciudad,
      'provincia': provincia,
      'codigoPostal': codigoPostal,
      'pais': pais,
    };
  }

  String get direccionCompleta {
    return '$calle $numero, $ciudad, $provincia - $codigoPostal, $pais';
  }
}
