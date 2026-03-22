#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# Fix Windows console encoding issue
import sys
if sys.platform == "win32":
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

import argparse
import json
import os
import requests
from pathlib import Path

# 读取 OpenClaw 配置
OPENCLAW_CONFIG = Path.home() / ".openclaw" / "openclaw.json"
config = json.loads(OPENCLAW_CONFIG.read_text(encoding="utf-8"))

# 直接获取飞书凭证
feishu_config = config["channels"]["feishu"]
app_id = feishu_config["appId"]
app_secret = feishu_config["appSecret"]

# 获取 tenant access token
def get_tenant_token(app_id: str, app_secret: str) -> str:
    url = "https://open.feishu.cn/open-apis/auth/v3/tenant_access_token/internal"
    resp = requests.post(url, json={"app_id": app_id, "app_secret": app_secret})
    data = resp.json()
    if data.get("code") != 0:
        raise RuntimeError(f"Failed to get token: {data}")
    return data["tenant_access_token"]

# 上传文件
def upload_file(token: str, file_path: str, file_type: str = "stream") -> str:
    url = "https://open.feishu.cn/open-apis/im/v1/files"
    with open(file_path, "rb") as f:
        files = {"file": (Path(file_path).name, f)}
        data = {"file_type": file_type}
        headers = {"Authorization": f"Bearer {token}"}
        resp = requests.post(url, headers=headers, files=files, data=data)
        result = resp.json()
        if result.get("code") != 0:
            raise RuntimeError(f"Failed to upload file: {result}")
        return result["data"]["file_key"]

# 发送文件消息
def send_file_message(token: str, receive_id: str, receive_id_type: str, file_key: str) -> None:
    url = "https://open.feishu.cn/open-apis/im/v1/messages"
    # 飞书要求 content 是 JSON 编码字符串，不是 JSON 对象
    content = json.dumps({"file_key": file_key})
    req_data = {
        "receive_id": receive_id,
        "msg_type": "file",
        "content": content,
    }
    params = {"receive_id_type": receive_id_type}
    headers = {"Authorization": f"Bearer {token}"}
    resp = requests.post(url, headers=headers, params=params, json=req_data)
    result = resp.json()
    if result.get("code") != 0:
        raise RuntimeError(f"Failed to send message: {result}")
    print("✅ Message sent successfully!")
    print(f"  File key: {file_key}")
    print(f"  Receive ID: {receive_id}")
    print(f"  Receive ID Type: {receive_id_type}")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--file", required=True, help="File to send")
    parser.add_argument("--receive-id", required=True, help="Receive chat/open/user ID")
    parser.add_argument("--receive-id-type", default="auto", help="receive_id type (chat_id/open_id/user_id/auto)")
    parser.add_argument("--file-type", default="stream", help="File type for Feishu")
    args = parser.parse_args()

    # Auto detect receive_id_type
    receive_id = args.receive_id
    receive_id_type = args.receive_id_type
    if receive_id_type == "auto":
        if receive_id.startswith("oc_"):
            receive_id_type = "chat_id"
        elif receive_id.startswith("ou_"):
            receive_id_type = "open_id"
        elif receive_id.startswith("on_"):
            receive_id_type = "user_id"
        else:
            raise ValueError(f"Cannot auto-detect receive_id_type for: {receive_id}")

    # Execute
    token = get_tenant_token(app_id, app_secret)
    file_key = upload_file(token, args.file, args.file_type)
    send_file_message(token, receive_id, receive_id_type, file_key)
    print("\n🎉 File sent successfully to Feishu!")

if __name__ == "__main__":
    main()
