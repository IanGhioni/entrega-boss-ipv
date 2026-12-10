extends Control

var allClasses: Array[String] = []

func _on_cerrar_pressed() -> void:
	self.visible = false;

func setupLevelAndChange(razas: Array[String]) -> void:
	GameManager.preparar_nivel(razas)
	Transicion.cambiar_escena("res://scenes/Presentacion.tscn")


func _on_nivel_1_pressed() -> void:
	setupLevelAndChange(["Humano"])

func _on_nivel_2_pressed() -> void:
	setupLevelAndChange(["Enano", "Mediano", "Goblin", "Gnomo"])


func _on_nivel_3_pressed() -> void:
	setupLevelAndChange(["Drow", "Elfo"])


func _on_nivel_4_pressed() -> void:
	setupLevelAndChange(["Humano", "Elfo", "Enano", "Mediano", "Orco", "Tiefling", "Dracónido",
		"Goblin", "Goliat", "Drow", "Sátiro", "Semi bestia", "Gnomo", "Tritón"])
