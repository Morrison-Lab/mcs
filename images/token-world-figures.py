"""Draw the shelf of tokens of chapters/predicates-quantifiers.qmd.

Usage: python3 images/token-world-figures.py images/
"""
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Polygon, Rectangle

out_dir = Path(sys.argv[1])

# Okabe-Ito colors, which stay distinct under the common color-vision deficiencies.
COLORS = {"red": "#D55E00", "blue": "#0072B2"}
SHELF = [
    ("a", "circle", "red"),
    ("b", "square", "blue"),
    ("c", "triangle", "red"),
    ("d", "circle", "blue"),
    ("e", "square", "red"),
]
HALF = 0.32  # half the width of a token


def token(ax, x, shape, color):
    """Draw one token centred at (x, 0.5)."""
    style = dict(fc=COLORS[color], ec="black", lw=1.4, zorder=2)
    if shape == "circle":
        ax.add_patch(Circle((x, 0.5), HALF, **style))
    elif shape == "square":
        ax.add_patch(Rectangle((x - HALF, 0.5 - HALF), 2 * HALF, 2 * HALF, **style))
    else:
        ax.add_patch(Polygon([(x - HALF, 0.5 - HALF), (x + HALF, 0.5 - HALF), (x, 0.5 + HALF)], **style))


def draw_shelf(path):
    fig, ax = plt.subplots(figsize=(6.4, 2.0))
    ax.plot([0.4, len(SHELF) + 0.6], [0.1, 0.1], color="black", lw=3, zorder=1)
    for slot, (name, shape, color) in enumerate(SHELF, start=1):
        token(ax, slot, shape, color)
        ax.text(slot, 1.05, f"${name}$", ha="center", va="center", fontsize=15)
        ax.text(slot, -0.2, f"slot {slot}", ha="center", va="center", fontsize=12)
        ax.text(slot, -0.5, color, ha="center", va="center", fontsize=10)
    ax.set_xlim(0.3, len(SHELF) + 0.7)
    ax.set_ylim(-0.7, 1.3)
    ax.set_aspect("equal")
    ax.axis("off")
    fig.savefig(path, dpi=200, bbox_inches="tight")
    plt.close(fig)


draw_shelf(out_dir / "token-world.png")
