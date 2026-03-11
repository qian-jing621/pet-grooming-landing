#!/bin/bash

# 显示公网地址的脚本

cd "$(dirname "$0")"

echo "🚀 启动服务..."

# 启动本地服务器
python3 -m http.server 8080 &
SERVER_PID=$!
echo "本地服务器已启动 (PID: $SERVER_PID)"

# 等待服务器启动
sleep 2

# 启动 ngrok
echo "🌐 启动 ngrok..."
ngrok http 8080 &
NGROK_PID=$!
echo "ngrok 已启动 (PID: $NGROK_PID)"

# 等待 ngrok 启动
echo "等待 ngrok 启动..."
sleep 5

# 获取公网地址
echo ""
echo "📋 获取公网地址..."
curl -s http://localhost:4040/api/tunnels > /tmp/ngrok_info.json

if [ -s /tmp/ngrok_info.json ]; then
    echo "✅ 成功获取到 ngrok 信息！"
    echo ""
    echo "🌐 公网地址："
    python3 -c "
import json
with open('/tmp/ngrok_info.json', 'r') as f:
    data = json.load(f)
    for tunnel in data.get('tunnels', []):
        print(f'  {tunnel[\"name\"]}: {tunnel[\"public_url\"]}')
    "
else
    echo "❌ 无法获取 ngrok 信息"
    echo "请手动访问 http://localhost:4040 查看 ngrok 状态"
fi

echo ""
echo "💡 使用方法："
echo "   1. 在浏览器中访问上面的公网地址"
echo "   2. 按 Ctrl+C 停止所有服务"
echo ""
echo "⏳ 服务正在运行... 按 Ctrl+C 停止"

# 保持脚本运行
wait
