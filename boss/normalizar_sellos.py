"""
Normaliza los sellos a una base neutra para poder colorearlos con `modulate` en Godot.

Qué hace con cada PNG:
  - Pasa los colores a escala de grises (luminancia).
  - Detecta la luminancia del relleno (mediana de los píxeles opacos que no son tinta/borde).
  - Reescala para que el relleno quede casi blanco (OBJETIVO). La tinta y el borde siguen oscuros.
  - Conserva el canal alfa original.

Como `modulate` MULTIPLICA, un relleno casi blanco da el color exacto elegido,
sin importar de qué color era el sello original.

Uso (desde la raíz del proyecto):
    pip install pillow numpy
    python normalizar_sellos.py [carpeta_entrada] [carpeta_salida]

Por defecto:
    entrada = assets/documentacion/sellos
    salida  = assets/documentacion/sellos_neutros   (no pisa los originales)
"""
import sys
from pathlib import Path

import numpy as np
from PIL import Image

OBJETIVO = 0.95        # luminancia final del relleno (1.0 = blanco puro)
UMBRAL_OSCURO = 0.20   # por debajo de esto un píxel se considera tinta/borde, no relleno
PESOS = np.array([0.299, 0.587, 0.114])


def normalizar(origen: Path, destino: Path) -> None:
    img = Image.open(origen).convert("RGBA")
    arr = np.asarray(img, dtype=np.float64) / 255.0
    rgb, alfa = arr[..., :3], arr[..., 3]

    lum = rgb @ PESOS
    relleno = (alfa > 0.5) & (lum > UMBRAL_OSCURO)
    if relleno.sum() < 10:
        print(f"  [!] {origen.name}: no encontré relleno claro, lo salteo")
        return

    lum_relleno = float(np.median(lum[relleno]))
    lum_nueva = np.clip(lum / lum_relleno * OBJETIVO, 0.0, 1.0)

    salida = np.dstack([lum_nueva, lum_nueva, lum_nueva, alfa])
    Image.fromarray((salida * 255.0 + 0.5).astype(np.uint8), "RGBA").save(destino)
    print(f"  {origen.name}: luminancia del relleno {lum_relleno:.2f} -> {OBJETIVO:.2f}")


def main() -> None:
    entrada = Path(sys.argv[1] if len(sys.argv) > 1 else "assets/documentacion/sellos")
    salida = Path(sys.argv[2] if len(sys.argv) > 2 else "assets/documentacion/sellos_neutros")

    if not entrada.is_dir():
        sys.exit(f"No existe la carpeta de entrada: {entrada}")
    salida.mkdir(parents=True, exist_ok=True)

    pngs = sorted(entrada.glob("sello*.png"))
    if not pngs:
        sys.exit(f"No encontré sello*.png en {entrada}")

    print(f"Normalizando {len(pngs)} sellos: {entrada} -> {salida}")
    for png in pngs:
        normalizar(png, salida / png.name)
    print("Listo. Revisá los resultados antes de usarlos en el juego.")


if __name__ == "__main__":
    main()