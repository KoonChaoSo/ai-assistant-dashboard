# 🦞 AI 助手 Dashboard

一个酷炫的 OpenClaw 个人 AI 助手状态监控面板。

## 🎯 功能特性

- ✅ 实时运行状态监控
- ✅ 已安装插件展示
- ✅ 消息统计与趋势图
- ✅ API 使用成本追踪
- ✅ 最近活动日志
- ✅ 响应式设计（手机/电脑都能看）

## 🚀 快速部署

### 方式 1: GitHub Pages (免费推荐)

```bash
# 1. 初始化 git 仓库
cd /home/gem/workspace/agent/workspace/projects/ai-assistant-dashboard
git init
git add .
git commit -m "Initial commit"

# 2. 创建 GitHub 仓库并推送
git remote add origin https://github.com/你的用户名/ai-dashboard.git
git push -u origin main

# 3. 在 GitHub 仓库设置中启用 GitHub Pages
# Settings → Pages → Source: main branch → Save
```

访问：`https://你的用户名.github.io/ai-dashboard/`

### 方式 2: Vercel (免费)

```bash
# 1. 安装 Vercel CLI
npm install -g vercel

# 2. 部署
cd /home/gem/workspace/agent/workspace/projects/ai-assistant-dashboard
vercel

# 3. 按提示操作，获得免费域名
```

### 方式 3: 本地预览

```bash
# 使用 Python 快速启动本地服务器
cd /home/gem/workspace/agent/workspace/projects/ai-assistant-dashboard
python3 -m http.server 8080

# 访问 http://localhost:8080
```

## 📊 数据对接 (TODO)

目前是静态数据，后续可以对接真实数据：

### 方案 A: 读取 Agent 日志文件
```javascript
// 读取 session logs
fetch('/api/logs')
  .then(res => res.json())
  .then(data => updateDashboard(data));
```

### 方案 B: 调用 Agent API
```javascript
// 调用 sessions_list 等 API
const sessions = await fetch('/api/sessions').then(r => r.json());
```

### 方案 C: 定时生成 JSON 数据
```bash
# 用 cron 定时运行脚本生成 data.json
node generate-data.js
```

## 🎨 自定义

### 修改主题色
编辑 `index.html` 中的 CSS：
```css
.gradient-bg {
  background: linear-gradient(135deg, #你的颜色 0%, #你的颜色 100%);
}
```

### 添加新指标
在 `dashboardData` 对象中添加数据，在 HTML 中添加对应的卡片。

## 💰 变现思路

1. **模板出售**: 打包成主题模板，卖 99-199 元
2. **代搭建服务**: 帮人部署，收费 300-500 元/次
3. **SaaS 版本**: 多用户 + 云端数据，99 元/月
4. **企业定制**: 加品牌 Logo、自定义指标，2000-5000 元

## 📝 更新日志

- **2026-03-10**: 初始版本，基础功能完成

## 🤝 贡献

欢迎提 Issue 和 PR！

---

**Made with ❤️ by AI Assistant**
