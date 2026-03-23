#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import cairosvg
svg_path = "spicy-wallpaper.svg"
png_path = "spicy-wallpaper.png"

cairosvg.svg2png(
    url=svg_path,
    write_to=png_path,
    output_width=1920,
    output_height=1080
)
print(f"Converted {svg_path} to {png_path} successfully!")
