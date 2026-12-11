
extends Control

signal documentacion_quemada
signal verificacion_finalizada(es_legal: bool)

@onready var contenedor_simbolos: HBoxContainer = $HBoxContainer

const ESCENAS_SIMBOLOS = {
	"Sol": preload("res://Entities/documentos/clasesMagicas/IconoSol.tscn"),
	"Luna": preload("res://Entities/documentos/clasesMagicas/IconoLuna.tscn"),
	"Estrella": preload("res://Entities/documentos/clasesMagicas/IconoEstrella.tscn"),
	"Espiral": preload("res://Entities/documentos/clasesMagicas/IconoEspiral.tscn")
}


const SECUENCIAS = {
	"Mago": ["Luna", "Sol", "Estrella", "Luna", "Estrella"],
	"Paladín": ["Espiral", "Luna", "Luna", "Sol", "Luna"],
	"Nigromante": ["Sol", "Estrella", "Espiral", "Estrella", "Estrella"],
	"Bardo": ["Sol", "Estrella", "Espiral", "Espiral", "Sol"],
}

const COLOR_CORRECTO = Color.GREEN
const COLOR_INCORRECTO = Color.RED

var secuencia_actual: Array = []
var posicion_actual: int = 0
var documento_legal: bool = true
var terminado: bool = false

var simbolos_instanciados: Dictionary = {}


func _ready():
	_crear_simbolos()


func _crear_simbolos():
	for nombre in ESCENAS_SIMBOLOS:
		var escena = ESCENAS_SIMBOLOS[nombre]
		var simbolo = escena.instantiate()

		contenedor_simbolos.add_child(simbolo)

		simbolo.presionado.connect(
			_al_presionar_simbolo.bind(nombre)
		)

		simbolos_instanciados[nombre] = simbolo


func configurar(clase: String, es_legal: bool):
	if not SECUENCIAS.has(clase):
		push_error("No existe una secuencia para: " + clase)
		return

	secuencia_actual = SECUENCIAS[clase].duplicate()
	documento_legal = es_legal

	posicion_actual = 0
	terminado = false

	_reiniciar_simbolos()


func _al_presionar_simbolo(nombre: String):
	if terminado:
		return

	var esperado = secuencia_actual[posicion_actual]

	if nombre != esperado:
		simbolos_instanciados[nombre].cambiar_color(Color(15.864, 1.84, 1.241, 1.0))
		await wait()
		_quemar_documentacion()
		return
	simbolos_instanciados[nombre].cambiar_color(Color(1.487, 15.864, 2.693, 1.0))
	await wait()
	simbolos_instanciados[nombre].cambiar_color(Color.WHITE)
	posicion_actual += 1

	if posicion_actual < secuencia_actual.size():
		return

	_finalizar_verificacion()


func _quemar_documentacion():
	terminado = true

	for simbolo in simbolos_instanciados.values():
		simbolo.bloquear()

	documentacion_quemada.emit()


func _finalizar_verificacion():
	terminado = true

	if documento_legal:
		for simbolo in simbolos_instanciados.values():
			simbolo.cambiar_color(Color(1.487, 15.864, 2.693, 1.0))
	else:
		for simbolo in simbolos_instanciados.values():
			simbolo.cambiar_color(Color(15.864, 1.84, 1.241, 1.0))

	for simbolo in simbolos_instanciados.values():
		simbolo.bloquear()

	verificacion_finalizada.emit(documento_legal)


func _reiniciar_simbolos():
	for simbolo in simbolos_instanciados.values():
		simbolo.reiniciar()

func wait() -> void:
	await get_tree().create_timer(0.2).timeout
