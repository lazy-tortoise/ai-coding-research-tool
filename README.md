# AI Coding Research Tool

一个专门调研AI编程技巧的智能工具，基于Claude Code插件系统构建。

## 项目概述

本工具旨在：
- 自动收集和分析AI编程最佳实践
- 提供智能化的技巧推荐和分类管理
- 集成Claude Agent Skills进行深度分析
- 构建开发者友好的知识库

## 核心功能

### 🔍 技巧收集器
- 多平台数据源集成（GitHub、Stack Overflow、Dev.to）
- 智能抓取和去重机制
- 实时更新和维护

### 🧠 智能分析器
- 基于Claude AI的内容分析
- 实用性和创新性评估
- 自动标签和分类生成

### 📚 分类管理系统
- 按技术栈分类（前端、后端、AI/ML等）
- 难度等级划分
- 应用场景标签

### 📊 效果评估器
- 用户反馈收集
- 应用效果跟踪
- 数据驱动的优化建议

### 🎯 推荐引擎
- 基于项目特征的个性化推荐
- 相似项目经验分享
- 趋势预测和热点提醒

## 技术架构

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   数据源层      │    │    分析层       │    │   应用层        │
│                 │    │                 │    │                 │
│ • GitHub API    │───▶│ • Claude AI     │───▶│ • Web界面       │
│ • Stack Overflow│    │ • Agent Skills  │    │ • CLI工具       │
│ • Dev.to        │    │ • 智能分析      │    │ • 插件系统      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   存储层        │    │   处理层        │    │   集成层        │
│                 │    │                 │    │                 │
│ • SQLite        │    │ • Go后端服务    │    │ • Claude Code   │
│ • JSON配置      │    │ • 数据处理管道  │    │ • MCP Servers   │
│ • 缓存系统      │    │ • API网关       │    │ • Webhooks      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 安装使用

### 环境要求
- Go 1.21+
- Node.js 18+
- Claude Code

### 安装步骤
```bash
# 克隆项目
git clone https://github.com/lazy-tortoise/ai-coding-research-tool.git

# 安装依赖
cd ai-coding-research-tool
go mod tidy
npm install

# 构建项目
make build

# 启动服务
./ai-coding-research-tool start
```

### Claude Code插件集成
```bash
# 安装插件
/plugin marketplace add lazy-tortoise/ai-coding-research-tool

# 使用技巧调研功能
/ai-research collect --source github --topic "React hooks"
/ai-research analyze --id 123
/ai-research recommend --project-path ./my-project
```

## 开发指南

### 项目结构
```
ai-coding-research-tool/
├── cmd/                    # 命令行工具
│   └── main.go
├── internal/               # 内部包
│   ├── collector/         # 数据收集器
│   ├── analyzer/          # 智能分析器
│   ├── classifier/        # 分类管理
│   └── recommender/       # 推荐引擎
├── pkg/                   # 公共包
│   ├── database/          # 数据库操作
│   ├── api/              # API客户端
│   └── utils/            # 工具函数
├── web/                   # Web界面
│   ├── src/
│   └── dist/
├── plugin/                # Claude Code插件
│   ├── CLAUDE.md
│   └── skills/
├── docs/                  # 文档
└── Makefile              # 构建脚本
```

### 贡献指南
1. Fork项目
2. 创建功能分支
3. 提交变更
4. 发起Pull Request

## 许可证
MIT License - 详见 [LICENSE](LICENSE) 文件

## 联系方式
- 项目主页：https://github.com/your-username/ai-coding-research-tool
- 问题反馈：https://github.com/your-username/ai-coding-research-tool/issues
- 邮箱：your-email@example.com