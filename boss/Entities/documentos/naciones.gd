class_name Naciones
extends RefCounted
## Fuente única de verdad de las naciones.
##  - El que tiene el MANUAL conoce color -> nación (NACION_POR_COLOR).
##  - El que ve el JUEGO conoce si la nación es aliada o enemiga (en el arte del mapa).
## El generador y validar() usan estas mismas tablas, así que si cambiás una nación
## o su estado acá, acordate de actualizar también el arte del mapa y el manual.

## Color del sello (clave) -> hex que se aplica con `modulate`. Ajustá mirando en pantalla.
const HEX_POR_COLOR := {
	# Colores con nación
	"magenta": "#D5259C",
	"verde_manzana": "#8DCC3F",
	"amarillo": "#F2D21B",
	"rojo": "#D92B2B",
	"celeste": "#5BC8F0",
	"rosa": "#F4A6C0",
	"naranja": "#F28A1E",
	"marron_claro": "#B98A5B",
	# Colores para despistar (no figuran en el manual)
	"azul": "#2F5FD0",
	"morado": "#7B3FB5",
	"verde": "#2E9E4F",
	"amarillo_crema": "#F3E6A8",
	"blanco": "#FFFFFF",
	"gris": "#8E8E8E",
}

## Color del sello -> nación (lo que dice el manual).
const NACION_POR_COLOR := {
	"magenta": "Quilmitania",
	"verde_manzana": "Bernalis",
	"amarillo": "Wildemount",
	"rojo": "Varelegar",
	"celeste": "Laplateou",
	"rosa": "Sarandinis",
	"naranja": "Avellardia",
	"marron_claro": "La Gran Capital",
}

## Estado de las naciones (lo que muestra el mapa). El resto son enemigas.
const NACIONES_ALIADAS := ["Bernalis", "Sarandinis", "Avellardia", "La Gran Capital"]

## Colores que no pertenecen a ninguna nación.
const COLORES_DESPISTE := ["azul", "morado", "verde", "amarillo_crema", "blanco", "gris"]


static func color_de(clave: String) -> Color:
	if HEX_POR_COLOR.has(clave):
		return Color.html(HEX_POR_COLOR[clave])
	return Color.WHITE


static func colores_aliados() -> Array:
	return NACION_POR_COLOR.keys().filter(
			func(c): return NACION_POR_COLOR[c] in NACIONES_ALIADAS)


static func colores_enemigos() -> Array:
	return NACION_POR_COLOR.keys().filter(
		func(c): return NACION_POR_COLOR[c] not in NACIONES_ALIADAS);
