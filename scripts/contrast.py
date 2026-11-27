#!/usr/bin/env python3
"""WCAG contrast ratio between two hex colors.

Usage:
  python3 scripts/contrast.py "#1A1A1A" "#FFF4D6"
  python3 scripts/contrast.py --brand output/brand/brand.json   # checks key pairs
"""
import json
import sys


def lum(hex_color: str) -> float:
    h = hex_color.lstrip("#")
    rgb = [int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)]
    lin = [c / 12.92 if c <= 0.03928 else ((c + 0.055) / 1.055) ** 2.4 for c in rgb]
    return 0.2126 * lin[0] + 0.7152 * lin[1] + 0.0722 * lin[2]


def ratio(a: str, b: str) -> float:
    la, lb = sorted((lum(a), lum(b)), reverse=True)
    return (la + 0.05) / (lb + 0.05)


def report(name: str, a: str, b: str) -> None:
    r = ratio(a, b)
    mark = "PASS AA" if r >= 4.5 else ("PASS large text only" if r >= 3 else "FAIL")
    print(f"{name:<34} {a} on {b}: {r:5.2f}:1  {mark}")


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--brand":
        c = {k: v["hex"] for k, v in json.load(open(sys.argv[2]))["colors"].items()}
        report("text on background", c["text"], c["background"])
        report("text_muted on background", c["text_muted"], c["background"])
        report("text on surface", c["text"], c["surface"])
        report("text on primary (buttons)", c["text"], c["primary"])
        report("white on primary (buttons)", "#FFFFFF", c["primary"])
        report("text on accent", c["text"], c["accent"])
    elif len(sys.argv) == 3:
        report("pair", sys.argv[1], sys.argv[2])
    else:
        print(__doc__)
        sys.exit(1)
