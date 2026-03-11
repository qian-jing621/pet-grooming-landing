#!/bin/bash

# 启动公网可访问的宠物美容网站服务器

cd "$(dirname "$0")"

# 检查是否安装了 ngrok
if ! command -v ngrok &> /dev/null; then
    echo "❌ 错误：ngrok 未安装"
    echo "请运行以下命令安装 ngrok："
    echo "  brew install ngrok"
    exit 1
fi

# 检查是否安装了 Python
if ! command -v python3 &> /dev/null; then
    echo "❌ 错误：Python 3 未安装"
    exit 1
fi

# 启动本地 HTTP 服务器
echo "🚀 启动本地 HTTP 服务器..."
python3 -m http.server 8080 &
SERVER_PID=$!

# 等待服务器启动
sleep 2

# 启动 ngrok
echo "🌐 启动 ngrok 公网服务..."
ngrok http 8080 &

# 等待 ngrok 启动
sleep 3

echo ""
echo "✅ 网站已启动！"
echo ""
echo "📊 本地地址: http://localhost:8080"
echo "🌐 公网地址: https://YOUR_NGROK_SUBDOMAIN.ngrok.io"
echo ""
echo "💡 提示："
echo "   1. ngrok 会提供一个临时的公网地址"
echo "   2. 地址会在 ngrok 控制台中显示"
echo "   3. 按 Ctrl+C 停止服务器"
echo ""
echo "⏳ 等待 ngrok 启动..."
sleep 5

# 显示 ngrok 状态
echo ""
echo "📡 ngrok 状态："
curl -s http://localhost:4040/api/tunnels | python3 -m json.tool

# 保持脚本运行
wait
