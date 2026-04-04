#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""获取常州天气"""

import urllib.request
import json
import sys

# 修复 Windows 控制台编码
if sys.platform == "win32":
    sys.stdout.reconfigure(encoding="utf-8")

def get_changzhou_weather():
    # 常州坐标
    LAT, LON = 31.81, 119.97
    url = (
        f"https://api.open-meteo.com/v1/forecast?"
        f"latitude={LAT}&longitude={LON}"
        f"&current_weather=true"
        f"&timezone=Asia%2FShanghai"
    )
    
    req = urllib.request.Request(url)
    with urllib.request.urlopen(req, timeout=10) as resp:
        data = json.loads(resp.read())
    
    current = data["current_weather"]
    temp = current["temperature"]
    weather_code = current["weathercode"]
    wind_speed = current["windspeed"]
    
    # 天气代码转描述
    descriptions = {
        0: "晴朗", 1: "大部晴朗", 2: "多云", 3: "阴天",
        45: "雾", 48: "雾凇",
        51: "小毛毛雨", 53: "毛毛雨", 55: "大毛毛雨",
        61: "小雨", 63: "中雨", 65: "大雨",
        71: "小雪", 73: "中雪", 75: "大雪",
        80: "小阵雨", 81: "阵雨", 82: "大阵雨",
        95: "雷暴", 96: "雷暴伴冰雹", 99: "强雷暴伴冰雹",
    }
    desc = descriptions.get(weather_code, f"未知({weather_code})")
    
    print(f"📍 常州天气")
    print(f"🌡️  温度: {temp}°C")
    print(f"🌤️  天气: {desc}")
    print(f"💨  风速: {wind_speed} km/h")

if __name__ == "__main__":
    get_changzhou_weather()
