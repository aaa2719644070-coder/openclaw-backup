#!/usr/bin/env python3
import requests
from PIL import Image

url = "https://pixnio.com/free-images/animals/cat/black-and-white-cat-free-images/download/black-and-white-cat-1200px.jpg"
response = requests.get(url)
print(f"Status: {response.status_code}, Length: {len(response.content)}")

with open("cow.jpg", "wb") as f:
    f.write(response.content)

# Verify and convert to PNG
try:
    im = Image.open("cow.jpg")
    print(f"Image opened successfully: {im.size}, format: {im.format}")
    im.save("cow.png", "PNG")
    print("Saved as cow.png")
except Exception as e:
    print(f"Error: {e}")
