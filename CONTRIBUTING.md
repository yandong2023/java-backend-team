# 贡献指南

感谢你对 Java 后端团队技能包的关注！我们欢迎任何形式的贡献。

## 🤝 如何贡献

### 报告问题

如果你发现了 Bug 或有功能建议，请：

1. 先搜索现有的 Issues，避免重复
2. 创建新的 Issue，清晰描述问题或建议
3. 提供必要的上下文信息（使用的 AI 工具、Java 版本、框架版本等）

### 提交代码

1. **Fork 本仓库**
   ```bash
   # 克隆你 fork 的仓库
   git clone https://github.com/your-username/java-backend-team.git
   cd java-backend-team
   ```

2. **创建分支**
   ```bash
   # 从 main 分支创建新分支
   git checkout -b feature/your-feature-name
   # 或
   git checkout -b fix/your-bug-fix
   ```

3. **进行修改**
   - 遵循现有的文档风格
   - 确保修改符合项目目标
   - 添加必要的说明和示例

4. **提交变更**
   ```bash
   git add .
   git commit -m "feat: 添加 XXX 功能"
   # 或
   git commit -m "fix: 修复 XXX 问题"
   ```

5. **推送到 GitHub**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **创建 Pull Request**
   - 在 GitHub 上创建 PR
   - 清晰描述你的修改
   - 关联相关的 Issue（如果有）

## 📝 提交信息规范

我们使用 [Conventional Commits](https://www.conventionalcommits.org/) 规范：

- `feat:` 新功能
- `fix:` Bug 修复
- `docs:` 文档更新
- `style:` 格式调整（不影响代码含义）
- `refactor:` 重构
- `test:` 测试相关
- `chore:` 构建过程或辅助工具的变动

示例：
```
feat: 添加 MyBatis-Plus 代码生成器配置示例
fix: 修正 AGENTS.md 中的事务传播行为说明
docs: 完善 README 中的使用示例
```

## 🎯 贡献方向

我们特别欢迎以下方向的贡献：

### 1. 文档完善
- 添加更多使用示例
- 补充最佳实践说明
- 翻译成其他语言
- 修正错别字和不准确的描述

### 2. 规则优化
- 补充编码规范
- 添加安全检查规则
- 完善性能优化建议
- 增加代码审查清单

### 3. 技术栈支持
- 添加新框架的支持（如 Quarkus、Micronaut）
- 补充中间件使用规范（如 Pulsar、Flink）
- 增加云原生相关实践（如 K8s、Service Mesh）

### 4. 工具集成
- 提供 IDE 插件配置
- 添加 CI/CD 集成示例
- 创建代码模板

### 5. 示例代码
- 提供完整的项目示例
- 添加常见场景的代码片段
- 创建测试用例模板

## ✅ 质量标准

提交的内容应该：

- **准确性**：技术描述准确，没有误导性信息
- **实用性**：能够解决实际问题，有应用价值
- **可读性**：表达清晰，易于理解
- **完整性**：包含必要的上下文和示例
- **一致性**：与现有内容风格保持一致

## 🔍 审查流程

1. 提交 PR 后，维护者会进行审查
2. 可能会提出修改建议
3. 根据反馈进行调整
4. 审查通过后合并到主分支

## 📋 文档结构说明

```
java-backend-team/
├── AGENTS.md              # AI 工作规则（核心文件）
├── .codex/
│   └── skills/
│       └── java-backend-team/
│           └── SKILL.md   # 技能详细说明（核心文件）
├── README.md              # 项目介绍和快速开始
├── USAGE_EXAMPLES.md      # 详细使用示例
├── CONTRIBUTING.md        # 贡献指南（本文件）
├── LICENSE                # 开源协议
└── install.sh             # 安装脚本
```

### 核心文件说明

- **AGENTS.md**：定义 AI 的工作模式、规则和约束，是 AI 行为的核心配置
- **SKILL.md**：详细的技能说明、最佳实践和参考文档

修改这两个文件时需要特别谨慎，确保：
- 规则清晰明确
- 不产生歧义
- 不相互矛盾
- 符合企业级 Java 开发的最佳实践

## 💡 贡献建议

### 新增规则时
1. 先在 Issue 中讨论必要性
2. 提供具体的使用场景
3. 说明为什么需要这条规则
4. 给出正反示例

### 修改现有规则时
1. 说明修改原因
2. 提供修改前后的对比
3. 评估影响范围
4. 考虑向后兼容性

### 添加示例时
1. 确保代码可运行
2. 包含必要的注释
3. 说明适用场景
4. 提供预期输出

## 🙏 致谢

感谢所有贡献者的付出！你的贡献将帮助更多开发者提升开发效率和代码质量。

## 📧 联系方式

如有任何问题，欢迎：
- 创建 Issue
- 发起 Discussion
- 提交 Pull Request

---

再次感谢你的贡献！🎉
