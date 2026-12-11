extends Control

@onready var multa_texto: Label = $PanelContainer/VBoxContainer/MultaTexto
@onready var sonido_multa = $SonidoMulta;
func set_texto(texto: String) -> void:
	multa_texto.text = texto

func limpiar() -> void:
	multa_texto.text = ""
	
func activarSonido() -> void:
	sonido_multa.play();
