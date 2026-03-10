#!/bin/bash

# 启动宠物美容网站本地服务器

cd "$(dirname "$0")"

echo "🐾 启动萌宠美容网站服务器..."
echo "📍 服务器地址: http://localhost:8080"
echo "💡 按 Ctrl+C 停止服务器"

python3 -m http.server 8080
