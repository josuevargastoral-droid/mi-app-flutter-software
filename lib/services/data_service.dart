import 'package:miapp/models/index.dart';

class DataService {
  // Datos simulados - SEXO
  static final List<Sexo> sexos = [
    Sexo(id: 1, nombre: 'Masculino', descripcion: 'Género masculino'),
    Sexo(id: 2, nombre: 'Femenino', descripcion: 'Género femenino'),
    Sexo(id: 3, nombre: 'Otro', descripcion: 'Otro género'),
  ];

  // Datos simulados - PERSONA
  static final List<Persona> personas = [
    Persona(
      id: 1,
      nombre: 'Juan',
      apellido: 'Pérez',
      cedula: '1234567890',
      sexoId: 1,
      email: 'juan@example.com',
      fechaNacimiento: DateTime(1990, 5, 15),
    ),
    Persona(
      id: 2,
      nombre: 'María',
      apellido: 'García',
      cedula: '0987654321',
      sexoId: 2,
      email: 'maria@example.com',
      fechaNacimiento: DateTime(1992, 8, 22),
    ),
    Persona(
      id: 3,
      nombre: 'Carlos',
      apellido: 'López',
      cedula: '1122334455',
      sexoId: 1,
      email: 'carlos@example.com',
      fechaNacimiento: DateTime(1988, 3, 10),
    ),
  ];

  // Datos simulados - DIRECCIÓN
  static final List<Direccion> direcciones = [
    Direccion(
      id: 1,
      personaId: 1,
      calle: 'Calle Principal',
      numero: '123',
      ciudad: 'Esmeraldas',
      provincia: 'Esmeraldas',
      codigoPostal: '080101',
      pais: 'Ecuador',
    ),
    Direccion(
      id: 2,
      personaId: 2,
      calle: 'Avenida Central',
      numero: '456',
      ciudad: 'Quito',
      provincia: 'Pichincha',
      codigoPostal: '170101',
      pais: 'Ecuador',
    ),
    Direccion(
      id: 3,
      personaId: 3,
      calle: 'Calle Secundaria',
      numero: '789',
      ciudad: 'Guayaquil',
      provincia: 'Guayas',
      codigoPostal: '090101',
      pais: 'Ecuador',
    ),
  ];

  // Datos simulados - TELÉFONO
  static final List<Telefono> telefonos = [
    Telefono(
      id: 1,
      personaId: 1,
      tipo: 'Celular',
      numero: '0991234567',
      extension: '',
      principal: true,
    ),
    Telefono(
      id: 2,
      personaId: 1,
      tipo: 'Fijo',
      numero: '062123456',
      extension: '',
      principal: false,
    ),
    Telefono(
      id: 3,
      personaId: 2,
      tipo: 'Celular',
      numero: '0987654321',
      extension: '',
      principal: true,
    ),
    Telefono(
      id: 4,
      personaId: 3,
      tipo: 'Celular',
      numero: '0998765432',
      extension: '',
      principal: true,
    ),
  ];

  // Datos simulados - ESTADO CIVIL
  static final List<EstadoCivil> estadosCiviles = [
    EstadoCivil(id: 1, nombre: 'Soltero', descripcion: 'Persona soltera'),
    EstadoCivil(id: 2, nombre: 'Casado', descripcion: 'Persona casada'),
    EstadoCivil(id: 3, nombre: 'Divorciado', descripcion: 'Persona divorciada'),
    EstadoCivil(id: 4, nombre: 'Viudo', descripcion: 'Persona viuda'),
    EstadoCivil(
      id: 5,
      nombre: 'Unión Libre',
      descripcion: 'Pareja en unión libre',
    ),
  ];

  // Métodos para obtener datos
  static Future<List<Sexo>> getSexos() async {
    await Future.delayed(Duration(milliseconds: 500));
    return sexos;
  }

  static Future<List<Persona>> getPersonas() async {
    await Future.delayed(Duration(milliseconds: 500));
    return personas;
  }

  static Future<List<Direccion>> getDirecciones() async {
    await Future.delayed(Duration(milliseconds: 500));
    return direcciones;
  }

  static Future<List<Telefono>> getTelefonos() async {
    await Future.delayed(Duration(milliseconds: 500));
    return telefonos;
  }

  static Future<List<EstadoCivil>> getEstadosCiviles() async {
    await Future.delayed(Duration(milliseconds: 500));
    return estadosCiviles;
  }

  // Métodos para filtrar por ID
  static Sexo? getSexoById(int id) {
    try {
      return sexos.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  static Persona? getPersonaById(int id) {
    try {
      return personas.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<Direccion> getDireccionesByPersonaId(int personaId) {
    return direcciones.where((d) => d.personaId == personaId).toList();
  }

  static List<Telefono> getTelefonosByPersonaId(int personaId) {
    return telefonos.where((t) => t.personaId == personaId).toList();
  }
}
