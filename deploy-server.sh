#!/bin/bash

# AI Dashboard API 部署脚本
# 用于在服务器上部署和运行 API 服务

echo "🤖 AI Dashboard API 部署脚本"
echo "=============================="
echo ""

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "❌ 未安装 Node.js，正在安装..."
    
    # 检测系统类型
    if [ -f /etc/debian_version ]; then
        # Debian/Ubuntu
        apt update && apt install -y nodejs npm
    elif [ -f /etc/redhat-release ]; then
        # CentOS/RHEL
        yum install -y nodejs npm
    else
        echo "❌ 无法识别操作系统，请手动安装 Node.js"
        echo "访问：https://nodejs.org/"
        exit 1
    fi
fi

echo "✅ Node.js 版本：$(node --version)"
echo "✅ npm 版本：$(npm --version)"
echo ""

# 创建项目目录
PROJECT_DIR="/opt/ai-dashboard"
echo "📁 创建项目目录：$PROJECT_DIR"
mkdir -p $PROJECT_DIR
cd $PROJECT_DIR

# 复制 API 文件
echo "📦 复制 API 文件..."
# 这里需要从本地上传 api.js
# 或者手动创建

# 创建 systemd 服务文件
echo "🔧 创建 systemd 服务..."
cat > /etc/systemd/system/ai-dashboard-api.service << 'EOF'
[Unit]
Description=AI Dashboard API Service
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/ai-dashboard
ExecStart=/usr/bin/node /opt/ai-dashboard/api.js
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal
SyslogIdentifier=ai-dashboard-api

[Install]
WantedBy=multi-user.target
EOF

# 重载 systemd
systemctl daemon-reload

# 启用并启动服务
echo "🚀 启动服务..."
systemctl enable ai-dashboard-api
systemctl start ai-dashboard-api

# 检查服务状态
echo ""
echo "📊 服务状态："
systemctl status ai-dashboard-api --no-pager

# 配置防火墙
echo ""
echo "🔥 配置防火墙..."
if command -v firewall-cmd &> /dev/null; then
    # CentOS/RHEL
    firewall-cmd --permanent --add-port=3888/tcp
    firewall-cmd --reload
    echo "✅ 防火墙规则已添加 (firewalld)"
elif command -v ufw &> /dev/null; then
    # Ubuntu/Debian
    ufw allow 3888/tcp
    echo "✅ 防火墙规则已添加 (ufw)"
elif command -v iptables &> /dev/null; then
    # 通用 iptables
    iptables -A INPUT -p tcp --dport 3888 -j ACCEPT
    echo "✅ 防火墙规则已添加 (iptables)"
else
    echo "⚠️ 未检测到防火墙工具，请手动开放 3888 端口"
fi

echo ""
echo "=============================="
echo "✅ 部署完成！"
echo ""
echo "📊 API 地址：http://$(curl -s ifconfig.me):3888/api/dashboard"
echo "💚 健康检查：http://$(curl -s ifconfig.me):3888/health"
echo ""
echo "📝 服务管理命令："
echo "  查看状态：systemctl status ai-dashboard-api"
echo "  重启服务：systemctl restart ai-dashboard-api"
echo "  查看日志：journalctl -u ai-dashboard-api -f"
echo "  停止服务：systemctl stop ai-dashboard-api"
echo ""
