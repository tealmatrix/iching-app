import random
import os
import tkinter as tk
from PIL import Image, ImageTk

# ──────── COIN FLIP LOGIC ────────

def flip_coin():
    return random.choice([2, 3])  # 2 = tails (yin), 3 = heads (yang)

def generate_line():
    tosses = [flip_coin() for _ in range(3)]
    line_value = sum(tosses)
    if line_value == 6:
        return '⚋', 'changing_yin'     # old yin
    elif line_value == 7:
        return '⚊', 'unchanging_yang' # young yang
    elif line_value == 8:
        return '⚋', 'unchanging_yin'  # young yin
    elif line_value == 9:
        return '⚊', 'changing_yang'   # old yang

# ──────── HEXAGRAM BUILDER ────────

def generate_hexagram():
    lines = []
    changing = []
    for i in range(6):
        symbol, change_type = generate_line()
        lines.append(symbol)
        changing.append(change_type)
    return lines, changing

def hexagram_to_index(lines):
    binary = ''.join(['1' if line == '⚊' else '0' for line in reversed(lines)])
    return int(binary, 2) + 1  # I Ching hexagrams are numbered 1–64

# ──────── IMAGE DISPLAY ────────

def show_hexagram_image(index):
    folder = "hexagrams"
    found_image = None

    for filename in os.listdir(folder):
        if filename.startswith(f"{index:02d}_") and filename.endswith(".png"):
            found_image = os.path.join(folder, filename)
            break

    if not found_image:
        print("Image not found for hexagram", index)
        return

    # GUI Window
    root = tk.Tk()
    root.title(f"Hexagram {index}")

    # Open and resize image to fit window while keeping aspect ratio
    img = Image.open(found_image)

    max_width, max_height = 600, 900  # Adjust to fit your screen
    img.thumbnail((max_width, max_height), Image.LANCZOS)

    tk_img = ImageTk.PhotoImage(img)

    label = tk.Label(root, image=tk_img)
    label.image = tk_img  # Keep a reference or image will disappear
    label.pack()

    root.mainloop()

# ──────── MAIN ORACLE FUNCTION ────────

def cast_iching():
    print("✨ Casting the coins... ✨\n")
    lines, changing = generate_hexagram()

    for i in range(5, -1, -1):  # Show from top to bottom
        print(lines[i])

    index = hexagram_to_index(lines)
    print(f"\nHexagram #: {index}")
    print("Changing lines:", [6 - i for i, c in enumerate(changing) if 'changing' in c])
    print("\n🖼️ Showing your painting...\n")

    show_hexagram_image(index)

# ──────── ENTRY POINT ────────

if __name__ == "__main__":
    cast_iching()
