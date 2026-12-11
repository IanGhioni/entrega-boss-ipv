extends Control

var aciertos:int;

@onready var action_sound: AudioStreamPlayer2D = $ActionSound
@onready var hover_sound: AudioStreamPlayer2D = $HoverSound
@onready var listado_multas_texto:Label = $StatsContainer/VBoxContainer2/VBoxContainer/Multas/Texto
func _ready() -> void:
	_calcular_puntaje();
	_setear_multas(VariablesGlobales.getMultas());

func _setear_multas(multasAMostrar: Array[String]) -> void:
	if !multasAMostrar.is_empty():
		var i = 0;
		while i < multasAMostrar.size(): 
			listado_multas_texto.text = listado_multas_texto.text + "** "+ textoVerificado(multasAMostrar[i]) + "\n"
			i = i+1;
			
func textoVerificado(texto: String) -> String:
	if texto.is_empty():
		return "Ciudadano con documentacion Valida"
	else:
		return texto;
		
func setUp(cant_aciertos: int) -> void:
	aciertos = cant_aciertos;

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

@onready var tramitados: Label = $StatsContainer/VBoxContainer2/VBoxContainer/Tramitados
@onready var multas: Label = $StatsContainer/VBoxContainer2/VBoxContainer/Multas
@onready var ganancias: Label = $Ganancias


func _calcular_puntaje() -> void:
	var cant_validos = VariablesGlobales.getPuntosTotales()
	var cant_ilegales = VariablesGlobales.getFallosTotales()
	
	tramitados.text = tramitados.text + " " + str(cant_validos + cant_ilegales);
	multas.text = multas.text + " " + str(cant_ilegales);

	ganancias.text = ganancias.text + str(cant_validos * 5 - cant_ilegales * 3);
