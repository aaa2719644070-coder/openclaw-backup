#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# Fix Windows console encoding
import sys
if sys.platform == "win32":
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

from PIL import ImageGrab

# Capture full desktop screenshot
screenshot = ImageGrab.grab()

# Save as PNG
output_path = "desktop-test.png"
screenshot.save(output_path, "PNG")

print(f"Screenshot saved to: {output_path}")
print(f"Size: {screenshot.width}x{screenshot.height}")
