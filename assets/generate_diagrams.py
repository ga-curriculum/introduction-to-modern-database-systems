"""
Module 1: Introduction to Modern Database Systems
PNG Diagram Generator — Database Families Map (Hub-and-Spoke)
Database Management with AI Integration | General Assembly
"""

import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyArrowPatch
import numpy as np

# ── Color palette ──────────────────────────────────────────────
BG     = "#0D1117"
CARD   = "#161B22"
BORDER = "#30363D"
BLUE   = "#58A6FF"
GREEN  = "#3FB950"
ORANGE = "#F78166"
PURPLE = "#BC8CFF"
YELLOW = "#E3B341"
TEAL   = "#39D353"
WHITE  = "#E6EDF3"
MUTED  = "#8B949E"

# ── Figure setup ───────────────────────────────────────────────
fig, ax = plt.subplots(figsize=(14, 10))
fig.set_facecolor(BG)
ax.set_facecolor(BG)
ax.set_xlim(-1.1, 1.1)
ax.set_ylim(-1.15, 1.15)
ax.axis("off")

# ── Helper: draw a circle node ─────────────────────────────────
def draw_circle(ax, x, y, radius, facecolor, edgecolor, label, fontsize=9,
                label_color=WHITE, bold=False):
    circle = plt.Circle((x, y), radius, facecolor=facecolor,
                         edgecolor=edgecolor, linewidth=2, zorder=3)
    ax.add_patch(circle)
    weight = "bold" if bold else "normal"
    ax.text(x, y, label, ha="center", va="center", fontsize=fontsize,
            color=label_color, fontweight=weight, zorder=4,
            multialignment="center")

# ── Helper: draw a line between two points ─────────────────────
def draw_line(ax, x0, y0, x1, y1, color, lw=1.8, alpha=0.75):
    ax.plot([x0, x1], [y0, y1], color=color, linewidth=lw,
            alpha=alpha, zorder=1)

# ── Hub ────────────────────────────────────────────────────────
hub_x, hub_y, hub_r = 0.0, 0.0, 0.155
draw_circle(ax, hub_x, hub_y, hub_r, CARD, BLUE,
            "Modern\nDatabases", fontsize=11, label_color=WHITE, bold=True)

# ── Spoke categories ───────────────────────────────────────────
categories = [
    # (label,                     angle_deg, color)
    ("Relational\n(PostgreSQL, MySQL)",      90,  BLUE),
    ("Document\n(MongoDB, Firestore)",       18,  ORANGE),
    ("Key-Value\n(Redis, DynamoDB)",        -54,  GREEN),
    ("Columnar\n(Cassandra, BigQuery)",     -126, PURPLE),
    ("Vector\n(pgvector, Pinecone)",         162, YELLOW),
]

cat_r   = 0.175   # category node radius
spoke_d = 0.62    # distance from hub center to category center

# Smaller example nodes beneath each category
examples = {
    "Relational\n(PostgreSQL, MySQL)": ["PostgreSQL", "MySQL"],
    "Document\n(MongoDB, Firestore)":  ["MongoDB",    "Firestore"],
    "Key-Value\n(Redis, DynamoDB)":    ["Redis",      "DynamoDB"],
    "Columnar\n(Cassandra, BigQuery)": ["Cassandra",  "BigQuery"],
    "Vector\n(pgvector, Pinecone)":    ["pgvector",   "Pinecone"],
}

ex_r    = 0.085   # example node radius
ex_off  = 0.27    # offset from category center along spoke direction

for label, angle_deg, color in categories:
    angle = np.radians(angle_deg)
    cx = spoke_d * np.cos(angle)
    cy = spoke_d * np.sin(angle)

    # Spoke line (hub edge → category edge)
    hub_edge_x = hub_r * np.cos(angle)
    hub_edge_y = hub_r * np.sin(angle)
    cat_edge_x = cx - cat_r * np.cos(angle)
    cat_edge_y = cy - cat_r * np.sin(angle)
    draw_line(ax, hub_edge_x, hub_edge_y, cat_edge_x, cat_edge_y, color)

    # Category node
    draw_circle(ax, cx, cy, cat_r, CARD, color, label,
                fontsize=8, label_color=color, bold=True)

    # Example nodes — offset further along same radial direction
    ex_labels = examples[label]
    # Perpendicular offsets so the two nodes sit side by side
    perp = np.radians(angle_deg + 90)
    spread = 0.12

    for i, ex_label in enumerate(ex_labels):
        side = (i - 0.5) * 2   # -1 or +1
        ex_cx = cx + ex_off * np.cos(angle) + side * spread * np.cos(perp)
        ex_cy = cy + ex_off * np.sin(angle) + side * spread * np.sin(perp)

        # Thin connector from category edge to example node
        cat_ex_dx = ex_cx - cx
        cat_ex_dy = ex_cy - cy
        dist = np.hypot(cat_ex_dx, cat_ex_dy)
        start_x = cx + (cat_r / dist) * cat_ex_dx
        start_y = cy + (cat_r / dist) * cat_ex_dy
        end_x   = ex_cx - (ex_r / dist) * cat_ex_dx
        end_y   = ex_cy - (ex_r / dist) * cat_ex_dy
        draw_line(ax, start_x, start_y, end_x, end_y,
                  color, lw=1.0, alpha=0.5)

        draw_circle(ax, ex_cx, ex_cy, ex_r, BG, color,
                    ex_label, fontsize=7, label_color=color)

# ── Title ──────────────────────────────────────────────────────
ax.text(0, 1.08, "Modern Database Families",
        ha="center", va="center", fontsize=15, color=WHITE,
        fontweight="bold")
ax.text(0, 1.00, "Five major categories — each designed for a different data problem",
        ha="center", va="center", fontsize=9, color=MUTED)

# ── Legend ─────────────────────────────────────────────────────
legend_items = [
    mpatches.Patch(facecolor=BLUE,   edgecolor=BLUE,   label="Relational / SQL"),
    mpatches.Patch(facecolor=ORANGE, edgecolor=ORANGE, label="Document Store"),
    mpatches.Patch(facecolor=GREEN,  edgecolor=GREEN,  label="Key-Value Store"),
    mpatches.Patch(facecolor=PURPLE, edgecolor=PURPLE, label="Columnar Store"),
    mpatches.Patch(facecolor=YELLOW, edgecolor=YELLOW, label="Vector / Embedding"),
]
legend = ax.legend(
    handles=legend_items, loc="lower center",
    ncol=5, frameon=True, framealpha=0.15,
    facecolor=CARD, edgecolor=BORDER,
    fontsize=8, labelcolor=WHITE,
    bbox_to_anchor=(0.5, -0.07),
)

# ── Save ───────────────────────────────────────────────────────
import os
out_dir = os.path.dirname(os.path.abspath(__file__))
out_path = os.path.join(out_dir, "database_families_map.png")
fig.savefig(out_path, dpi=180, bbox_inches="tight",
            facecolor=BG, edgecolor="none")
print(f"Saved: {out_path}")
plt.close(fig)
