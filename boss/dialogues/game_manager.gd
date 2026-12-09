extends Node

var cantidad_inmigrantes: int = 5
var tiempo_nivel: float = 150.0
var razas_nivel: Array[String] = []
var clases_nivel: Array[String] = []
var cant_multas: int = 0;

var nombreNpcActual: String
var esValido: bool
var motivosPorMostrar: Array[String]
var dataNpcActual: DocData
var nroRespuestaInicial:int;
var nroVerdaderoNegativo:int;
const RETRATOS_SHEET: Texture2D = preload("res://assets/personajes_imagen.jpeg")
const COLUMNAS := 8
const FILAS := 6

var voz_npc_actual: AudioStream = null
var retratoNpcActual: int = 0

@warning_ignore("integer_division")
func getRetrato(indice: int) -> AtlasTexture:
	var _celda := RETRATOS_SHEET.get_size() / Vector2(COLUMNAS, FILAS)
	var col := indice % COLUMNAS
	var fila := indice / COLUMNAS
	var atlas := AtlasTexture.new()
	atlas.atlas = RETRATOS_SHEET
	
	const MARGEN := Vector2(85, 40)   # medilo en un editor de imagen
	const TAMANO := Vector2(173, 173)
	const PASO := Vector2(208, 188)   # tamaño + separación

	atlas.region = Rect2(MARGEN + Vector2(col, fila) * PASO, TAMANO)
	
	#atlas.region = Rect2(Vector2(col, fila) * celda, celda)
	return atlas

func retratoAleatorio() -> int:
	return randi() % (COLUMNAS * FILAS)

#GETTERS Y SETTERS
func esNpcValido() -> bool:
	return motivosPorMostrar.is_empty()
	
func getNombreNpcActual() -> String:
	return nombreNpcActual
	
func getMotivos() -> Array[String]:
	return motivosPorMostrar

func getCantidadMultas() -> int:
	return self.cant_multas;
	
func getSaludoInicial() -> String:
	var saludosIniciales = [
		"Hola buen dia, todo bien?",
		"Holaaaa, como anda la caballeria Berazachusetts?",
		"Que onda papa, todo groso? todo piolasa man??",
		"Buenas tardes caballeros, hermoso dia para una estadia en este hermoso reino..."
	]
	self.nroRespuestaInicial = randi() % saludosIniciales.size();
	return saludosIniciales[nroRespuestaInicial];

func getRespuestaInicial() -> String:
	var respuestasIniciales = [
		"Hola que tal, Documentacion por favor...",
		"Señor. Necesito que presente su documentacion...",
		"...",
		"Buenas tardes señor, estadia que requiere documentacion... si me permite...",
	]
	return respuestasIniciales[nroRespuestaInicial];

func esRespuestaAmpliaInicial() -> bool:
	return nroRespuestaInicial == 2;

func esRespuestaAmpliaVerdaderaNegativa() -> bool:
	return nroVerdaderoNegativo == 1;
	
func getComentarioFinalInicial() -> String:
	var comentariosFinales = [
		"Si como no...",
		"Por supuesto soldado, vamos con esa",
		"...",
		"Como no, aqui tiene toda la documentacion...",
	]
	return comentariosFinales[nroRespuestaInicial];
func actualizarNombreNpcDialogo(nombreNpc: String) -> void:
	nombreNpcActual = nombreNpc
	
func actualizarMotivos(motivos: Array[String]) -> void:
	motivosPorMostrar = motivos
	
func actualizarDataNpcActual(npcData: DocData) -> void:
	dataNpcActual = npcData

func actualizarRetratoNpc(indice: int) -> void:
	retratoNpcActual = indice

func actualizarMulta() -> void:
	cant_multas = cant_multas + 1;

#Respuestas NPCs validos e invalidos
func respuestaDeTipo_(decisionTexto: String) -> String:
	var raza = dataNpcActual.raza
	var clase = dataNpcActual.clase
	var es_legal = self.esNpcValido()

	match decisionTexto:
		"Aceptar":
			if not es_legal:
				return _generar_falso_positivo(raza, clase)
			else:
				return _generar_verdadero_positivo(raza, clase) 

		"Rechazar":
			if not es_legal:
				return _generar_verdadero_negativo(raza, clase) 
			else:
				return _generar_falso_negativo(raza, clase) 
	return ""; # No deberia pasar...

func _generar_falso_positivo(raza: String, clase: String) -> String:
	var respuestas = [
		"¡Joya, maestro! Sabía que pasaba como piña. ¡Nos re vimos!",
		"¿Posta me dejás pasar? Digo... ¡Obvio, rey! Un abrazo.",
		"Qué pillo que soy, pasé de una. Se nota que no miraste bien mis papeles de " + clase + "...",
		"¡Zarpado! Y eso que pensé que me ibas a rebotar por ser " + raza + ". ¡Chau loco!"
	]
	return respuestas[randi() % respuestas.size()]

func _generar_verdadero_positivo(raza: String, clase: String) -> String:
	var respuestas = [
		"Se agradece, fiera. Todo legal como corresponde.",
		"Y sí capo, los " + raza + " somos de los buenos. Nos vemos.",
		"De una, todo piola. Un buen " + clase + " nunca anda en cosas raras.",
        "Espectacular, inspector. Nos estamos viendo por Berazachusetts."
	]
	return respuestas[randi() % respuestas.size()]

func _generar_verdadero_negativo(raza: String, clase: String) -> String:
	var respuestas = [
		"Uhhh, me re cabió. Bueno me voy, hasta luego.",
		"Haceme la gamba, soy un pobre " + clase + " laburante...",
		"Ya fue, me las tomo. Encima que soy " + raza + " me hacés esta secuencia. Qué ortiva loco.",
        "Uh, me descubriste. Bueno me tomo el palo nomas. Adios."
	]
	self.nroVerdaderoNegativo = randi() % respuestas.size();
	return respuestas[nroVerdaderoNegativo]

func _generar_falso_negativo(raza: String, clase: String) -> String:
	var respuestas = [
		"¡Pará un cacho! ¿Qué me rebotás si tengo todo en regla? ¡Fijate bien, la proxima...!",
		"¿Cualquiera me mandás? ¡Soy un " + clase + " de primera, mirá bien los papeles, gil!",
		"Che, me parece que estás re ciego. ¡Revisá de nuevo, te juro por los " + raza + " que está todo legal!",
        "¡No te la puedo creer! Te traje todo perfecto, ¿qué queres que te invente, flaco?"
	]
	return respuestas[randi() % respuestas.size()]

func preparar_nivel(razas) -> void:
	self.razas_nivel = razas
