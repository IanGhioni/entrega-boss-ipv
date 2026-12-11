extends Control

@onready var nodo_animacion:AnimationPlayer = $AnimacionCartel;

func activarAnimacion(animacion:StringName) -> void:
	nodo_animacion.play(animacion);


#639 360
