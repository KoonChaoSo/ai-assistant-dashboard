#!/bin/bash

# AI Dashboard 自动部署脚本
# 使用方法：./auto-deploy.sh root@YOUR_SERVER_IP

set -e

SERVER=$1
if [ -z "$SERVER" ]; then
    echo "❌ 用法：$0 root@服务器IP"
    echo "例子：$0 root@YOUR_SERVER_IP"
    exit 1
fi

echo "🤖 AI Dashboard 自动部署"
echo "=========================="
echo "目标服务器：$SERVER"
echo ""

# 检查 SSH 连接
echo "🔑 检查 SSH 连接..."
if ! ssh -o ConnectTimeout=10 $SERVER "echo '连接成功'" > /dev/null 2>&1; then
    echo "❌ 无法连接到服务器，请检查："
    echo "   1. SSH 密钥是否配置"
    echo "   2. 服务器防火墙是否开放 SSH"
    echo ""
    echo "💡 如果是阿里云/腾讯云，需要先在控制台配置 SSH 密钥"
    exit 1
fi
echo "✅ SSH 连接成功"
echo ""

# 创建远程目录
echo "📁 创建远程目录..."
ssh $SERVER "mkdir -p /opt/ai-dashboard"
echo "✅ 目录创建完成"
echo ""

# 上传文件
echo "📦 上传文件..."
scp api.js deploy-server.sh config.example.js $SERVER:/opt/ai-dashboard/
echo "✅ 文件上传完成"
echo ""

# 执行部署脚本
echo "🚀 执行部署脚本..."
ssh $SERVER "cd /opt/ai-dashboard && chmod +x deploy-server.sh && ./deploy-server.sh"
echo ""

# 验证服务
echo "✅ 验证服务..."
if ssh $SERVER "curl -s http://localhost:3888/health" > /dev/null 2>&1; then
    echo "✅ API 服务运行正常！"
    PUBLIC_IP=$(ssh $SERVER "curl -s ifconfig.me")
    echo ""
    echo "🎉 部署完成！"
    echo "=========================="
    echo ""
    echo "📊 API 地址：http://${PUBLIC_IP}:3888/api/dashboard"
    echo "💚 健康检查：http://${PUBLIC_IP}:3888/health"
    echo ""
    echo "📝 服务管理命令："
    echo "   ssh $SERVER 'systemctl status ai-dashboard-api'"
    echo "   ssh $SERVER 'journalctl -u ai-dashboard-api -f'"
    echo ""
    echo "🌐 下一步："
    echo "   1. 在阿里云控制台开放 3888 端口"
    echo "   2. 修改 index.html 中的 API_BASE 为 http://${PUBLIC_IP}:3888"
    echo "   3. 提交到 GitHub"
    echo "   4. 访问 GitHub Pages 查看 Dashboard"
    echo ""
else
    echo "❌ 服务启动失败，请检查日志："
    ssh $SERVER "journalctl -u ai-dashboard-api -n 20"
    exit 1
fi
