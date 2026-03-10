# 🦞 AI Dashboard 上传 GitHub 完整指南

## 📋 前提条件
- 你有 GitHub 账号（已确认：KoonChaoSo）
- 本地电脑已安装 Git
- 仓库已创建：https://github.com/KoonChaoSo/ai-assistant-dashboard

---

## 🚀 方式 1: 手动推送（推荐）

### 步骤 1: 克隆仓库到本地

打开你的电脑终端（Terminal / Git Bash），执行：

```bash
# 克隆空仓库
git clone https://github.com/KoonChaoSo/ai-assistant-dashboard.git
cd ai-assistant-dashboard
```

### 步骤 2: 复制代码文件

把以下文件从服务器复制到你本地电脑的 `ai-assistant-dashboard` 文件夹：

**需要复制的文件：**
```
✅ index.html          # Dashboard 主页面
✅ api.js              # 数据 API 服务
✅ start.sh            # 启动脚本
✅ README.md           # 项目说明
✅ .gitignore          # Git 忽略文件
✅ LICENSE             # 开源协议
```

**复制方法（选一种）：**

#### 方法 A: 用 SCP 命令（推荐）
```bash
# 在你的电脑执行（不是在服务器）
scp user@server:/home/gem/workspace/agent/workspace/projects/ai-assistant-dashboard/* ./ai-assistant-dashboard/
```

#### 方法 B: 手动下载上传
1. 从服务器下载这 6 个文件
2. 解压/复制到你本地的 `ai-assistant-dashboard` 文件夹

#### 方法 C: 用 VS Code Remote
如果你有 VS Code Remote 连接服务器：
1. 打开远程文件夹 `/home/gem/workspace/agent/workspace/projects/ai-assistant-dashboard`
2. 全选这 6 个文件
3. 下载到本地 `ai-assistant-dashboard` 文件夹

### 步骤 3: 提交并推送

在本地终端执行：

```bash
cd ai-assistant-dashboard

# 添加所有文件
git add .

# 提交
git commit -m "🦞 Initial commit: AI Assistant Dashboard with OpenClaw integration"

# 推送到 GitHub（需要输入账号密码）
git push -u origin main
```

**输入凭证：**
- Username: `KoonChaoSo`
- Password: 你的 GitHub 密码 **或** Personal Access Token

### 步骤 4: 验证

访问：https://github.com/KoonChaoSo/ai-assistant-dashboard

应该能看到所有代码文件！✅

---

## 🌐 启用 GitHub Pages（生成公网链接）

### 步骤 1: 进入仓库设置
访问：https://github.com/KoonChaoSo/ai-assistant-dashboard/settings/pages

### 步骤 2: 配置 Pages
- **Source**: Deploy from a branch
- **Branch**: 选择 `main` / `main branch` / `root`
- 点击 **Save**

### 步骤 3: 等待部署
等 1-2 分钟，页面会显示：

```
Your site is live at https://KoonChaoSo.github.io/ai-assistant-dashboard/
```

### 步骤 4: 访问 Dashboard
打开浏览器访问上面的链接，就能看到你的 Dashboard 了！🎉

---

## 🔧 方式 2: 用 GitHub Token 自动推送（高级）

### 生成 Personal Access Token

1. 访问：https://github.com/settings/tokens
2. 点击 **"Generate new token (classic)"**
3. 填写：
   - Note: `AI Dashboard Upload`
   - Expiration: `90 days` 或更长
   - Scopes: 勾选 ✅ **repo** (Full control of private repositories)
4. 点击 **Generate token**
5. **复制 Token**（只显示一次！）

### 用 Token 推送

```bash
cd /home/gem/workspace/agent/workspace/projects/ai-assistant-dashboard

# 替换 YOUR_TOKEN 为实际的 token
git remote set-url origin https://YOUR_TOKEN@github.com/KoonChaoSo/ai-assistant-dashboard.git

# 推送
git push -u origin main
```

---

## 📱 部署后的效果

### GitHub 仓库
https://github.com/KoonChaoSo/ai-assistant-dashboard

### 公网 Dashboard
https://KoonChaoSo.github.io/ai-assistant-dashboard/

### 功能
- ✅ 展示 OpenClaw 运行状态
- ✅ 显示已安装技能列表
- ✅ 会话统计
- ✅ 活动日志
- ✅ 响应式设计（手机/电脑都能看）

---

## ⚠️ 常见问题

### Q1: 推送时提示 "Permission denied"
**解决**: 确认你有仓库写入权限，或用 Personal Access Token 代替密码。

### Q2: GitHub Pages 显示 404
**解决**: 等 2-5 分钟，Pages 需要时间构建。确认 `index.html` 在根目录。

### Q3: Dashboard 数据不显示
**解决**: 
- 前端目前连接的是 `localhost:3888`
- 需要部署后端 API 才能看到真实数据
- 或修改 `index.html` 中的 `API_BASE` 为你的服务器地址

---

## 🎯 下一步优化建议

1. **静态数据版**（简单）
   - 修改 `index.html`，把数据写死
   - 纯静态页面，GitHub Pages 直接能跑

2. **动态数据版**（高级）
   - 用 Vercel/Netlify 部署前端
   - 用云函数部署 API (`api.js`)
   - 实现真实数据展示

3. **商业化版本**
   - 添加多用户支持
   - 支持多个 OpenClaw 实例
   - 做成 SaaS 服务

---

**祝你部署顺利！有问题随时问我！** 🦞

---

_Made with 🦞 by 小梨_
