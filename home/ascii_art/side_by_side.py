#!/usr/bin/env python3
import os, sys, subprocess, pty, select

# Dimensiones perfectas para que quede alineado con fastfetch
# El texto de fastfetch tiene alrededor de 22-24 líneas de alto.
# Definimos el rectángulo para el GIF: 38 celdas de ancho por 22 celdas de alto.
IMAGE_WIDTH = 38
IMAGE_HEIGHT = 22
GAP = "   "

gif_path = "/home/tommy/Descargas/anime-dance-anime.gif"

# Lanzamos kitty icat de forma asíncrona.
# ¡MUY IMPORTANTE!: Usamos '--scale-up' para obligar a Kitty a escalar el GIF de baja resolución
# al tamaño completo del rectángulo de 38x22 celdas.
# Con '--place 38x22@0x0' se dibuja arriba a la izquierda y se mantiene reproduciéndose asíncronamente.
try:
    subprocess.Popen(
        ["kitty", "+kitten", "icat", "--scale-up", "--place", f"{IMAGE_WIDTH}x{IMAGE_HEIGHT}@0x0", "--loop", "-1", gif_path],
        stdout=sys.stdout, stderr=subprocess.DEVNULL
    )
except Exception:
    pass

# Obtener los datos de fastfetch
env = os.environ.copy()
env["TERM"] = "xterm-256color"
env["COLORTERM"] = "truecolor"
env.pop("NO_COLOR", None)

master, slave = pty.openpty()
proc = subprocess.Popen(
    ["fastfetch"],
    stdout=slave, stderr=slave,
    env=env, close_fds=True
)
os.close(slave)

chunks = []
while True:
    try:
        r, _, _ = select.select([master], [], [], 0.5)
        if not r:
            break
        data = os.read(master, 4096)
        if not data:
            break
        chunks.append(data)
    except OSError:
        break

proc.wait()
os.close(master)

fetch_text = b"".join(chunks).decode("utf-8", errors="replace")
fetch_lines = fetch_text.splitlines()

# Rellenar o recortar para alinear la altura del bloque con la de la imagen
n = max(len(fetch_lines), IMAGE_HEIGHT)
padded_fetch = fetch_lines + [""] * (n - len(fetch_lines))

# Imprimir fastfetch desplazado a la derecha de la animación
output = []
for line in padded_fetch:
    output.append(" " * IMAGE_WIDTH + GAP + line)

print("\n".join(output))
