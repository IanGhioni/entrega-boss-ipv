class_name InventarioUI
extends Control
## Inventario con el mapa: MapaChico (en el slot) <-> MapaGrande (expandido y arrastrable).
## API pública: mostrar(), ocultar(), expandir(), plegar().

enum Estado { PLEGADO, EXPANDIDO }

## z_index del mapa expandido. Mayor que el de los documentos (0) para que siempre quede arriba.
@export var z_mapa: int = 10
## Espacio extra a la derecha al limitar el arrastre, para que la pestaña "Plegar"
## no quede cortada por el borde de la pantalla.
@export var margen_derecho: float = 40.0

@onready var mapa_chico: Sprite2D = $InventarioContainer/MarginContainer/MapaChico
@onready var mapa_grande: Sprite2D = $MapaGrande
@onready var boton_plegar: Button = $MapaGrande/PlegarMapa

var _estado: Estado = Estado.PLEGADO
var _arrastrando: bool = false
var _offset_agarre: Vector2 = Vector2.ZERO
var _posicion_inicial: Vector2 = Vector2.ZERO


func _ready() -> void:
	# El mapa expandido aparece donde lo dejaste posicionado en el editor.
	_posicion_inicial = mapa_grande.position
	mapa_grande.z_index = z_mapa
	boton_plegar.pressed.connect(plegar)
	ocultar() # arranca oculto hasta la primera entrega de documentos


# --- API pública -------------------------------------------------------------

func mostrar() -> void:
	plegar()
	visible = true


func ocultar() -> void:
	plegar()
	visible = false


func expandir() -> void:
	if _estado == Estado.EXPANDIDO:
		return
	_estado = Estado.EXPANDIDO
	mapa_grande.position = _posicion_inicial
	mapa_grande.visible = true
	mapa_chico.visible = false


func plegar() -> void:
	_estado = Estado.PLEGADO
	_arrastrando = false
	mapa_grande.visible = false
	mapa_chico.visible = true


# --- Input -------------------------------------------------------------------
# Uso _input (y no _unhandled_input) porque InventarioContainer es un Control y
# podría consumir el clic antes de que llegue a _unhandled_input.

func _input(event: InputEvent) -> void:
	if not is_visible_in_tree() or get_tree().paused:
		return

	var clic := event as InputEventMouseButton
	if clic == null or clic.button_index != MOUSE_BUTTON_LEFT:
		return

	if not clic.pressed:
		_arrastrando = false
		return

	var mouse := get_global_mouse_position()

	if _estado == Estado.PLEGADO:
		if _sprite_contiene(mapa_chico, mouse):
			expandir()
			get_viewport().set_input_as_handled()
	elif _control_contiene(boton_plegar, mouse):
		return # el botón Plegar maneja su propio clic
	elif _sprite_contiene(mapa_grande, mouse):
		_offset_agarre = mapa_grande.global_position - mouse
		_arrastrando = true
		# Consumimos el clic: no llega a los botones ni al documento que haya debajo.
		get_viewport().set_input_as_handled()


func _process(_delta: float) -> void:
	if not _arrastrando:
		return
	# Si el mouse ya no está apretado (soltó fuera de la ventana, etc.), soltamos el mapa.
	if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_arrastrando = false
		return
	mapa_grande.global_position = _limitar_al_viewport(get_global_mouse_position() + _offset_agarre)


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_arrastrando = false


# --- Helpers -----------------------------------------------------------------

## Mantiene el mapa ENTERO dentro del viewport (más un margen a la derecha para la pestaña).
func _limitar_al_viewport(pos: Vector2) -> Vector2:
	var rect := mapa_grande.get_rect()
	var escala := mapa_grande.global_scale.abs()
	var esquina_sup_izq := rect.position * escala # relativa al origen del nodo
	var tamanio := rect.size * escala
	var vp := get_viewport_rect()

	var min_pos := vp.position - esquina_sup_izq
	var max_pos := vp.end - tamanio - esquina_sup_izq - Vector2(margen_derecho, 0.0)
	return pos.clamp(min_pos, max_pos.max(min_pos))


func _sprite_contiene(sprite: Sprite2D, punto_global: Vector2) -> bool:
	return sprite.is_visible_in_tree() \
		and sprite.get_rect().has_point(sprite.to_local(punto_global))


## Hit-test que respeta rotación/escala del Control (la pestaña puede estar rotada).
func _control_contiene(control: Control, punto_global: Vector2) -> bool:
	if not control.is_visible_in_tree():
		return false
	var local := control.get_global_transform().affine_inverse() * punto_global
	return Rect2(Vector2.ZERO, control.size).has_point(local)
