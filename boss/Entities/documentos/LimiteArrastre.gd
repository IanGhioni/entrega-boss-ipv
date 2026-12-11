class_name LimiteArrastre

## Limita `pos` para que el CENTRO del objeto quede dentro del viewport.
## Como mucho, se puede sacar la mitad del objeto por cualquier borde.
## offset_centro: distancia del origen del nodo al centro de su rect (ZERO si el origen está centrado).
## reserva_derecha: espacio que se deja libre a la derecha (para que no tape una pestaña).
static func limitar(pos: Vector2, viewport: Rect2, offset_centro: Vector2 = Vector2.ZERO, reserva_derecha: float = 0.0) -> Vector2:
	var area := Rect2(viewport.position, viewport.size - Vector2(reserva_derecha, 0.0))
	var centro := pos + offset_centro
	centro = centro.clamp(area.position, area.end)
	return centro - offset_centro
