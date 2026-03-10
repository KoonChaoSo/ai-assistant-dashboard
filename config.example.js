/**
 * AI Dashboard - 配置文件示例
 * 
 * 使用方法：
 * 1. 复制此文件为 config.js
 * 2. 修改下面的配置项
 * 3. api.js 会自动读取配置
 */

module.exports = {
  // API 服务端口
  port: 3888,
  
  // 工作区路径（根据你的实际路径修改）
  workspaceRoot: '/home/gem/workspace/agent',
  
  // 是否启用认证（生产环境建议启用）
  auth: {
    enabled: false,
    token: 'your-secret-token-here'
  },
  
  // 允许的 IP 白名单（可选）
  ipWhitelist: [
    // '127.0.0.1',
    // 'YOUR_SERVER_IP',
  ],
  
  // 日志配置
  logging: {
    enabled: true,
    level: 'info' // debug, info, warn, error
  }
};
