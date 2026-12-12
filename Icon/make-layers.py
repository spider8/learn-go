# Gera as camadas do ícone: duas goroutines ligadas por um canal, com uma mensagem a caminho.
# Uso: python3 Icon/make-layers.py  (grava em Icon/AppIcon.icon/Assets)
from pathlib import Path


def svg(body):
    return (
        '<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">\n'
        + body
        + "</svg>\n"
    )


LEFT, RIGHT, MID = 268, 756, 512

layers = {
    # O canal: um tubo entre as duas goroutines.
    "canal": f'  <rect x="{LEFT}" y="{MID - 78}" width="{RIGHT - LEFT}" height="156" rx="78" fill="#D4F2FA"/>\n',
    # As goroutines: um círculo em cada ponta, com o miolo da cor da marca.
    "goroutines": "".join(
        f'  <circle cx="{x}" cy="{MID}" r="156" fill="#FFFFFF"/>\n'
        f'  <circle cx="{x}" cy="{MID}" r="64" fill="#00739A"/>\n'
        for x in (LEFT, RIGHT)
    ),
    # A mensagem: uma seta dupla andando da esquerda para a direita dentro do canal.
    "mensagem": "".join(
        f'  <path d="M{x} {MID - 50} L{x + 54} {MID} L{x} {MID + 50}" fill="none" stroke="#00A3CC" '
        'stroke-width="36" stroke-linecap="round" stroke-linejoin="round"/>\n'
        for x in (440, 530)
    ),
}

out = Path(__file__).parent / "AppIcon.icon" / "Assets"
out.mkdir(parents=True, exist_ok=True)
for old in out.glob("*.svg"):
    old.unlink()
for name, body in layers.items():
    (out / f"{name}.svg").write_text(svg(body))
    print(name, "ok")
