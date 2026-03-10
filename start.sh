#!/bin/bash

# AI Assistant Dashboard 启动脚本

echo "🦞 启动 AI Dashboard..."
echo ""

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "❌ 错误：未找到 Node.js"
    echo "请先安装 Node.js: https://nodejs.org/"
    exit 1
fi

# 进入项目目录
cd "$(dirname "$0")"

# 启动 API 服务
echo "📊 启动 API 服务..."
node api.js &
API_PID=$!

# 等待 API 启动
sleep 2

# 检查 API 是否启动成功
if kill -0 $API_PID 2>/dev/null; then
    echo ""
    echo "✅ Dashboard 已启动！"
    echo ""
    echo "📱 访问地址：http://localhost:3888/health"
    echo "📊 数据接口：http://localhost:3888/api/dashboard"
    echo ""
    echo "💡 提示：用浏览器打开 index.html 查看 Dashboard"
    echo ""
    echo "按 Ctrl+C 停止服务"
    echo ""
    
    # 等待用户中断
    wait $API_PID
else
    echo "❌ API 服务启动失败"
    exit 1
fi
