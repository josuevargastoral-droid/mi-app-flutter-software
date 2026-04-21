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
      personaId: json['personaId'] ?? 0,
      calle: json['calle'] ?? 'Sin calle',
      numero: json['numero'] ?? 'S/N',
      ciudad: json['ciudad'] ?? 'Sin ciudad',
      provincia: json['provincia'] ?? 'Sin provincia',
      codigoPostal: json['codigoPostal'] ?? '00000',
      pais: json['pais'] ?? 'Sin país',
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
