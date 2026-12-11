extends DocumentoBase

@onready var campo_nombre: Label = %CampoNombre
@onready var campo_clase: Label = %CampoClase
@onready var campo_raza: Label = %CampoRaza
@onready var sello: Sprite2D = %Sello
@onready var simbolos := [%Simbolo1, %Simbolo2, %Simbolo3, %Simbolo4, %Simbolo5]
@onready var pase_de_vacaciones: Node2D = $PaseDeVacaciones
@onready var icon_pase_vacaciones: Sprite2D = $PaseDeVacaciones/Icon
@onready var runas_magicas: Control = $RunasMagicas
@onready var fuego: AnimatedSprite2D = $AnimationPlayer/Fuego
@onready var sonido_de_fuego: AudioStreamPlayer2D = $AnimationPlayer/SonidoDeFuego

@onready var campo_vencimiento: Label = %CampoVencimiento
@onready var icono_vencimiento: Sprite2D = $InfoPila/Campo4/IconoCalendario

const ICONO_VENCIMIENTO := "res://assets/documentacion/iconos-vencimiento/%s-icon.png"

const ICONOS_PASES_VALIDOS := "res://assets/documentacion/bajitos/iconosValidos/"
const ICONOS_PASES_INVALIDOS := "res://assets/documentacion/bajitos/iconosInvalidos/"
const RUTA_SELLO := "res://assets/documentacion/sellos/sello%s.png"

var clickeado = false
var posicionOriginal: Vector2;
var is_active_expand:bool = false;
var diferencia_relativa: Vector2 = Vector2.ZERO; 

signal documentacion_quemada

func _process(_delta: float) -> void:
	if clickeado:
		#En el siguiente frame, si sucede que el mouse sigue activo sin ser apretado fisicamente,
		# chau bug
		if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): 
			clickeado = false
			return
		global_position = LimiteArrastre.limitar(
			get_global_mouse_position() + diferencia_relativa,
			get_viewport_rect()
		)

func setup(d: DocData) -> void:
	campo_nombre.text = d.nombre
	campo_clase.text = d.clase
	campo_raza.text = d.raza
	campo_vencimiento.text = str(d.vencimiento_anio)
	icono_vencimiento.texture = load(ICONO_VENCIMIENTO % d.vencimiento_elemento)
	sello.texture = load(RUTA_SELLO % d.sello)
	sello.modulate = Naciones.color_de(d.color_sello)
	
	pase_de_vacaciones.visible = (
		d.raza in GeneradorNPC.RAZAS_CON_PASE_VACACIONES
		and d.tiene_pase_vacaciones
	)
	
	if d.clase in ["Mago", "Nigromante", "Paladín", "Bardo"]:
		runas_magicas.visible = true
		runas_magicas.configurar(d.clase, d.runas_magicas_validas)
	else:
		runas_magicas.visible = false

	if d.pase_vacaciones_valido:
		icon_pase_vacaciones.texture = obtener_icono_random(ICONOS_PASES_VALIDOS)
	else:
		icon_pase_vacaciones.texture = obtener_icono_random(ICONOS_PASES_INVALIDOS)

	for i in simbolos.size():
		if i < d.simbolos.size():
			simbolos[i].texture = load("res://assets/documentacion/elfos/simbolos/%s.png" % d.simbolos[i])
			simbolos[i].visible = true
		else:
			simbolos[i].visible = false


func _on_expandir_doc_pressed() -> void:
	if not is_active_expand:
		posicionOriginal = position;
		position = Vector2(556.0, 304.0);
		scale = Vector2(1.3,1.3);
	else:
		position = posicionOriginal;
		scale = Vector2.ONE;
	is_active_expand = not is_active_expand;
	

func obtener_icono_random(ruta: String) -> Texture2D:
	var archivos = Array(DirAccess.get_files_at(ruta))
	var pngs = archivos.filter(func(archivo: String):
		return archivo.get_extension().to_lower() == "png"
	)
	
	var archivo_random: String = pngs.get(randi_range(0, pngs.size()-1))
	return load(ruta + archivo_random) as Texture2D

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			diferencia_relativa = global_position - get_global_mouse_position() 
			clickeado = true

func _input(event: InputEvent) -> void: #Evita que el mouse quede "pegado" en el doc y lo suelta cuando sale de su area 
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			clickeado = false

func _notification(what: int) -> void:  # Si el mouse sale fuera de la ventana, suelta el doc cuando vuelve
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		if what == NOTIFICATION_WM_MOUSE_EXIT:
			clickeado = false


func _on_runas_magicas_documentacion_quemada() -> void:
	sonido_de_fuego.play()
	fuego.global_position = self.global_position
	fuego.visible = true
	fuego.play("iniciarFuego")
	await fuego.animation_finished
	fuego.play("waiting")
	self.visible = false
	fuego.play("terminarFuego")
	await fuego.animation_finished
	fuego.visible = false
	
	documentacion_quemada.emit()
