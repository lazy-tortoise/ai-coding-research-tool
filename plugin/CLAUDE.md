# AI Coding Research Tool - Claude Code Plugin

这是一个专门用于调研AI编程技巧的Claude Code插件工具。

## 功能概述

### 核心能力

- **智能收集**: 自动从多个平台收集最新的AI编程技巧和最佳实践
- **深度分析**: 使用Claude AI分析技巧的实用性、创新性和适用性
- **分类管理**: 按技术栈、难度等级、应用场景进行智能分类
- **效果评估**: 跟踪技巧的实际应用效果和用户反馈
- **个性化推荐**: 基于项目特征推荐最适合的编程技巧

### 主要命令

#### 数据收集命令
```bash
# 收集GitHub上的AI编程技巧
/ai-research collect --source github --topic "React hooks" --limit 50

# 收集Stack Overflow相关内容
/ai-research collect --source stackoverflow --tags "react" "hooks" --days 30

# 从Dev.to收集文章
/ai-research collect --source devto --query "AI programming" --category "tutorial"
```

#### 智能分析命令
```bash
# 分析特定技巧
/ai-research analyze --id 123 --deep-analysis

# 批量分析收集的内容
/ai-research analyze --batch --source github --topic "TypeScript"

# 评估技巧质量
/ai-research evaluate --id 123 --criteria usefulness,innovation,applicability
```

#### 分类管理命令
```bash
# 自动分类
/ai-research classify --auto --all

# 手动分类
/ai-research classify --id 123 --category "frontend" --difficulty "intermediate"

# 查看分类统计
/ai-research stats --by-category --by-difficulty
```

#### 推荐命令
```bash
# 基于当前项目推荐
/ai-research recommend --project-path . --context "React application"

# 个性化推荐
/ai-research recommend --user-preference frontend,typescript --limit 10

# 趋势推荐
/ai-research trending --days 7 --category "AI/ML"
```

#### 搜索和浏览命令
```bash
# 搜索技巧
/ai-research search --query "React performance optimization" --category frontend

# 浏览最新收集
/ai-research browse --latest --limit 20

# 查看热门技巧
/ai-research popular --category all --days 30
```

## 使用场景

### 1. 项目开发前调研
```bash
# 为新React项目调研最佳实践
/ai-research collect --topic "React best practices 2024"
/ai-research analyze --deep-analysis
/ai-research recommend --project-type "react-spa"
```

### 2. 技术选型支持
```bash
# 比较不同框架的AI编程技巧
/ai-research compare --frameworks "react,vue,angular" --aspect "performance"
```

### 3. 代码审查辅助
```bash
# 分析代码中的潜在改进点
/ai-research code-review --file src/components/Button.tsx --suggest-improvements
```

### 4. 学习路径规划
```bash
# 为开发者定制学习路径
/ai-research learning-path --skill-level "intermediate" --goal "fullstack"
```

## Agent Skills 集成

本插件包含以下专业的Agent Skills：

### research-collector
专门负责数据收集和预处理的Skill
- 多平台数据源集成
- 智能去重和过滤
- 内容质量评估

### research-analyzer
深度内容分析Skill
- 技巧实用性评估
- 创新性分析
- 适用场景判断

### research-classifier
智能分类管理Skill
- 自动标签生成
- 难度等级评估
- 技术栈识别

### research-recommender
个性化推荐Skill
- 项目特征分析
- 用户偏好学习
- 趋势预测

## 配置选项

### 数据源配置
```json
{
  "sources": {
    "github": {
      "enabled": true,
      "rate_limit": 100,
      "search_repos": ["awesome-ai-programming", "ai-coding-examples"]
    },
    "stackoverflow": {
      "enabled": true,
      "tags": ["ai", "machine-learning", "automation"],
      "min_score": 5
    },
    "devto": {
      "enabled": true,
      "categories": ["programming", "ai", "tutorial"],
      "min_reactions": 10
    }
  }
}
```

### 分析配置
```json
{
  "analysis": {
    "criteria": {
      "usefulness": 0.4,
      "innovation": 0.3,
      "applicability": 0.3
    },
    "min_quality_score": 0.6,
    "language_support": ["javascript", "python", "go", "rust"]
  }
}
```

### 推荐配置
```json
{
  "recommendation": {
    "personalization": true,
    "trending_weight": 0.3,
    "similarity_threshold": 0.7,
    "max_recommendations": 20
  }
}
```

## 数据管理

### 本地存储
- 技巧数据存储在 `~/.ai-research/data/` 目录
- 支持SQLite数据库和JSON文件两种格式
- 自动备份和版本管理

### 云同步（可选）
- 支持GitHub Gist同步
- 团队共享配置
- 跨设备数据同步

## 扩展开发

### 添加新的数据源
1. 在 `internal/collector/` 目录下实现新的收集器
2. 注册到收集器管理器
3. 添加相应的配置选项

### 自定义分析器
1. 实现 `internal/analyzer/Analyzer` 接口
2. 注册分析器到分析引擎
3. 定义分析指标和权重

### 扩展推荐算法
1. 实现自定义推荐逻辑
2. 集成机器学习模型
3. 优化推荐准确性

## 故障排除

### 常见问题

**Q: 数据收集速度慢？**
A: 调整并发数和API限制，或启用增量收集模式。

**Q: 分析结果不准确？**
A: 调整分析权重配置，或提供更多训练数据。

**Q: 推荐不相关？**
A: 完善用户偏好设置，或调整相似度计算算法。

### 日志和调试
```bash
# 查看详细日志
/ai-research logs --level debug --component collector

# 测试连接性
/ai-research test-connection --source github

# 验证配置
/ai-research validate-config
```

## 贡献指南

欢迎贡献代码和想法！请查看项目的贡献指南了解详情。

## 许可证

MIT License - 详见项目根目录的LICENSE文件。