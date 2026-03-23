#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# Fix Windows console encoding
import sys
if sys.platform == "win32":
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

import requests
import json
import os

# Feishu credentials
APP_ID = "cli_a93f20494ab8dbd7"
APP_SECRET = "fTrcsskGRn2SCKrBclo5FekFVvKdXHGA"
RECEIVE_OPEN_ID = "ou_69df2f09fe85c96ae5be67c78ddd5211"
FILE_PATH = "C:\\Users\\iris\\.openclaw\\workspace\\found-anime-avatar.jpg"

def get_tenant_token():
    url = "https://open.feishu.cn/open-apis/auth/v3/tenant_access_token/internal"
    payload = {"app_id": APP_ID, "app_secret": APP_SECRET}
    r = requests.post(url, json=payload)
    data = r.json()
    if data.get("code") != 0:
        print(f"Get token error: {data}")
        sys.exit(1)
    return data["tenant_access_token"]

def upload_image(token, file_path):
    url = "https://open.feishu.cn/open-apis/im/v1/images"
    headers = {"Authorization": f"Bearer {token}"}
    file_name = os.path.basename(file_path)
    
    with open(file_path, "rb") as f:
        files = {"image": (file_name, f, "image/jpeg")}
        data = {"image_type": "message"}
        r = requests.post(url, headers=headers, data=data, files=files)
    
    result = r.json()
    if result.get("code") != 0:
        print(f"Upload error: {result}")
        sys.exit(1)
    return result["data"]["image_key"]

if __name__ == "__main__":
    print("Getting token...")
    token = get_tenant_token()
    print(f"Token OK")
    
    print(f"Uploading: {FILE_PATH}")
    image_key = upload_image(token, FILE_PATH)
    print(f"Upload OK, image_key: {image_key}")
    
    url = "https://open.feishu.cn/open-apis/im/v1/messages"
    headers = {
        "Authorization": f"Bearer {token}",
        "Content-Type": "application/json; charset=utf-8"
    }
    
    content = {"image_key": image_key}
    payload = {
        "receive_id": RECEIVE_OPEN_ID,
        "msg_type": "image",
        "content": json.dumps(content)
    }
    params = {"receive_id_type": "open_id"}
    
    r = requests.post(url, headers=headers, params=params, json=payload)
    result = r.json()
    
    if result.get("code") != 0:
        print(f"Send error: {result}")
        sys.exit(1)
    
    print(f"\n✅ 找到了！图片已经发送成功！")
