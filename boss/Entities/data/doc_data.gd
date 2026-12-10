class_name DocData
extends Resource

@export var tipo: String
@export var nombre: String
@export var clase: String
@export var raza: String
@export var sello: String = ""
@export var simbolos: Array[int] = []
@export var tiene_pase_vacaciones: bool = true # solo para bajitos
@export var pase_vacaciones_valido: bool = true
@export var vencimiento_anio: int = 0
@export var vencimiento_elemento: String = ""  # "aire", "fuego", "tierra" o "agua"
@export var runas_magicas_validas: bool = true
@export var color_sello: String = ""
