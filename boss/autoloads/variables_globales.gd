extends Node

@export var puntos_totales:int;
@export var fallos_totales:int;
@export var estaEnTutorial:bool;
@export var cant_multas:int = 0;
@export var textosMultas: Array[String] = [];

func getMultas() -> Array[String]:
	return self.textosMultas;
	
func getPuntosTotales() -> int:
	return self.puntos_totales;

func sumarAcierto() -> void:
	puntos_totales = puntos_totales + 1;
	
func sumarFallo()-> void:
	fallos_totales = fallos_totales + 1;

func registrarMulta(contenidoMulta: StringName) -> void:
	cant_multas = cant_multas + 1;
	textosMultas.push_back(contenidoMulta);
	
func getFallosTotales() -> int:
	return self.fallos_totales;

func resetarEstadistica() -> void:
	puntos_totales = 0;
	fallos_totales = 0;
	cant_multas = 0;

func getCantidadMultas() -> int:
	return self.cant_multas;
