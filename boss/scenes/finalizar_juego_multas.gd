extends Control

@onready var multas: Label = $StatsContainer/MarginContainer/VBoxContainer2/VBoxContainer/Multas
var aciertos:int;

@onready var action_sound: AudioStreamPlayer2D = $ActionSound
@onready var hover_sound: AudioStreamPlayer2D = $HoverSound
@onready var listado_multas_texto:Label = $StatsContainer/MarginContainer/VBoxContainer2/VBoxContainer/Multas/Texto
func _ready() -> void:
	_setear_multas(VariablesGlobales.getMultas());

func setUp(cant_aciertos: int) -> void:
	aciertos = cant_aciertos;

func _setear_multas(multasAMostrar: Array[String]) -> void:
	listado_multas_texto.text = "** "+ textoVerificado(multasAMostrar[0]) + "\n\n" + "** "+  textoVerificado(multasAMostrar[1]) + "\n\n" + "** " + textoVerificado(multasAMostrar[2]) 

func textoVerificado(texto: String) -> String:
	if texto.is_empty():
		return "Ciudadano con documentacion Valida"
	else:
		return texto;
func _on_play_pressed() -> void:
	action_sound.play(); # elijo creer que cuando estén las transiciones, esto suene
	Transicion.cambiar_escena("res://scenes/Presentacion.tscn")
	VariablesGlobales.resetarEstadistica();
	
func _on_back_menu_button_pressed() -> void:
	action_sound.play();
	Transicion.cambiar_escena("res://Main.tscn")
	VariablesGlobales.resetarEstadistica();

func _on_quit_pressed() -> void:
	get_tree().quit();

func _on_mouse_entered() -> void:
	hover_sound.play();
