extends TextureButton

signal presionado

@onready var sprite: Sprite2D = $Sprite2D


func _ready():
	pressed.connect(_al_presionar)


func _al_presionar():
	presionado.emit()


func cambiar_color(color: Color):
	sprite.modulate = color


func reiniciar():
	sprite.modulate = Color.WHITE
	disabled = false


func bloquear():
	disabled = true
