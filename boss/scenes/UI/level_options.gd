extends Control

var allClasses: Array[String] = [
	"Guerrero", "Mago", "Paladin", "Nigromante", "Barbaro",
	"Santero", "Druida", "Clérigo", "Caballero", "Pícaro",
	"Brujo", "Arquero", "Espadachín", "Bardo"
]
var allClassesMenosMagicas: Array[String] = [
	"Guerrero", "Paladin", "Barbaro", "Santero", 
	"Druida", "Clérigo", "Caballero", "Pícaro",
	"Arquero", "Espadachín", "Bardo"
]

func _on_cerrar_pressed() -> void:
	self.visible = false;

func setupLevelAndChange(razas: Array[String], clases: Array[String]) -> void:
	GameManager.preparar_nivel(razas, clases)
	Transicion.cambiar_escena("res://scenes/Presentacion.tscn")


func _on_nivel_1_pressed() -> void:
	setupLevelAndChange(["Humano"], allClassesMenosMagicas)

func _on_nivel_2_pressed() -> void:
	setupLevelAndChange(["Enano", "Mediano", "Goblin", "Gnomo"], allClassesMenosMagicas)


func _on_nivel_3_pressed() -> void:
	setupLevelAndChange(["Drow", "Elfo"] , allClassesMenosMagicas)

func _on_nivel_4_pressed() -> void:
	setupLevelAndChange(["Humano"], ["Mago", "Nigromante", "Paladin", "Bardo"])

func _on_nivel_5_pressed() -> void:
	setupLevelAndChange(["Humano", "Elfo", "Enano", "Mediano", "Orco", "Tiefling", "Dracónido",
		"Goblin", "Goliat", "Drow", "Sátiro", "Semi bestia", "Gnomo", "Tritón"] , allClasses)
