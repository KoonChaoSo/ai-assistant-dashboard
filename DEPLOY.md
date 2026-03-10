# 🚀 AI Dashboard 部署指南

## 📋 架构说明

```
┌──────────────────────────────────────┐
│  GitHub Pages (公开)                  │
│  https://yourname.github.io/         │
│  - index.html (前端界面)             │
│  - 静态资源                           │
└──────────────────────────────────────┘
              ↓
┌──────────────────────────────────────┐
│  你的服务器 (私有)                     │
│  http://你的IP:3888                   │
│  - api.js (后端 API)                 │
│  - 真实数据                           │
└──────────────────────────────────────┘
```

---

## 🔧 后端 API 部署（你的服务器）

### 前提条件
- 服务器：Linux (Ubuntu/CentOS)
- Node.js: v14+ 
- 公网 IP: 已开放端口

### 步骤 1: 上传文件到服务器

```bash
# 方法 A: 用 SCP 上传
scp api.js deploy-server.sh root@你的 IP:/opt/ai-dashboard/

# 方法 B: 用 Git 克隆
git clone https://github.com/KoonChaoSo/ai-assistant-dashboard.git
cd ai-assistant-dashboard
```

### 步骤 2: 运行部署脚本

```bash
# 进入项目目录
cd /opt/ai-dashboard

# 给脚本执行权限
chmod +x deploy-server.sh

# 运行部署
./deploy-server.sh
```

部署脚本会自动：
- ✅ 检查并安装 Node.js
- ✅ 创建 systemd 服务
- ✅ 配置防火墙
- ✅ 启动 API 服务

### 步骤 3: 验证 API

```bash
# 测试健康检查
curl http://localhost:3888/health

# 测试数据接口
curl http://localhost:3888/api/dashboard
```

### 步骤 4: 开放防火墙端口

**阿里云/腾讯云 ECS** 需要在控制台安全组开放 3888 端口：
- 协议：TCP
- 端口：3888
- 授权对象：0.0.0.0/0（或指定 IP）

---

## 🌐 前端部署（GitHub Pages）

### 步骤 1: 修改 API 地址

编辑 `index.html`，找到：

```javascript
const API_BASE = 'http://YOUR_SERVER_IP:3888'; // ⚠️ 替换为你的服务器 IP
```

改成你的服务器 IP。

### 步骤 2: 提交到 GitHub

```bash
git add .
git commit -m "🔧 配置 API 地址"
git push origin main
```

### 步骤 3: 启用 GitHub Pages

1. 访问：https://github.com/你的用户名/ai-assistant-dashboard/settings/pages
2. Branch 选 `main`
3. Save

### 步骤 4: 访问 Dashboard

打开浏览器访问：
```
https://你的用户名.github.io/ai-assistant-dashboard/
```

---

## 🔒 安全加固（可选）

### 1. 启用 API Token 认证

修改 `api.js`，添加认证中间件：

```javascript
const API_TOKEN = 'your-secret-token';

function authenticate(req, res) {
  const token = req.headers['authorization'];
  if (!token || token !== API_TOKEN) {
    res.writeHead(401);
    res.end(JSON.stringify({ error: 'Unauthorized' }));
    return false;
  }
  return true;
}
```

### 2. 配置 IP 白名单

在 `config.js` 中设置：

```javascript
ipWhitelist: [
  '127.0.0.1',
  '你的 GitHub Pages IP',
]
```

### 3. 使用 HTTPS

用 Nginx 反向代理 + Let's Encrypt 证书：

```bash
# 安装 Nginx
apt install nginx

# 配置反向代理
cat > /etc/nginx/sites-available/ai-dashboard << 'EOF'
server {
    listen 443 ssl;
    server_name your-domain.com;
    
    ssl_certificate /etc/letsencrypt/live/your-domain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/your-domain.com/privkey.pem;
    
    location / {
        proxy_pass http://localhost:3888;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
EOF
```

---

## 📊 服务管理

### 查看状态
```bash
systemctl status ai-dashboard-api
```

### 重启服务
```bash
systemctl restart ai-dashboard-api
```

### 查看日志
```bash
journalctl -u ai-dashboard-api -f
```

### 停止服务
```bash
systemctl stop ai-dashboard-api
```

### 卸载服务
```bash
systemctl disable ai-dashboard-api
rm /etc/systemd/system/ai-dashboard-api.service
rm -rf /opt/ai-dashboard
```

---

## ⚠️ 常见问题

### Q1: API 无法访问
**检查**:
- 服务是否运行：`systemctl status ai-dashboard-api`
- 防火墙是否开放：`netstat -tlnp | grep 3888`
- 安全组是否配置（云服务器）

### Q2: 前端显示 "API 请求失败"
**检查**:
- `index.html` 中的 `API_BASE` 是否正确
- 服务器 IP 是否能从外网访问
- 浏览器控制台是否有 CORS 错误

### Q3: 数据不更新
**解决**: API 每次请求都会读取最新数据，检查 `api.js` 是否正确读取文件。

---

## 🎯 下一步

1. ✅ 部署后端 API 到你的服务器
2. ✅ 修改前端 API 地址
3. ✅ 提交到 GitHub
4. ✅ 启用 GitHub Pages
5. ✅ 分享给别人看！

---

_Made with ❤️ by Open Source Community_
