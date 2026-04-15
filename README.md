# Java 后端团队技能包

<div align="center">

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Java](https://img.shields.io/badge/Java-8%2B-orange.svg)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.x%20%7C%203.x-brightgreen.svg)

**专为生产级 Java 后端项目设计的 AI 编程助手技能包**

[快速开始](#-使用方法) · [使用示例](USAGE_EXAMPLES.md) · [贡献指南](CONTRIBUTING.md) · [更新日志](CHANGELOG.md)

</div>

---

## 📋 简介

这是一个面向企业级 Java 后端团队的 AI Skill 配置包，旨在帮助开发团队在使用 AI 编程助手（如 Windsurf、Cursor、Codex 等）时，获得更专业、更安全、更符合团队规范的代码建议。

### 核心目标

- ✅ **稳定性优先**：所有代码变更以最小风险为前提
- ✅ **架构一致性**：严格遵循分层架构和编码规范
- ✅ **可审查性**：保持变更范围小、逻辑清晰、易于回滚
- ✅ **业务导向**：代码设计体现业务语义，易于理解和维护

## 📦 包含文件

- **`AGENTS.md`**：AI 助手的工作模式和规则定义
- **`.codex/skills/java-backend-team/SKILL.md`**：详细的技能说明和最佳实践

## 🏗️ 推荐的仓库结构

```text
your-java-project/
├─ AGENTS.md                          # AI 工作规则（放在项目根目录）
├─ .codex/
│  └─ skills/
│     └─ java-backend-team/
│        └─ SKILL.md                  # 技能详细说明
├─ src/
│  └─ main/
│     ├─ java/
│     │  └─ com/yourcompany/project/
│     │     ├─ controller/            # 控制器层
│     │     ├─ service/               # 服务层
│     │     ├─ manager/               # 管理器层
│     │     ├─ repository/            # 数据访问层
│     │     ├─ entity/                # 实体类
│     │     ├─ dto/                   # 数据传输对象
│     │     └─ vo/                    # 视图对象
│     └─ resources/
│        ├─ application.yml
│        └─ mapper/                   # MyBatis XML
├─ pom.xml                            # Maven 配置
└─ README.md
```

## 🚀 使用方法

### 方式一：使用 Windsurf / Cursor

1. 将 `AGENTS.md` 和 `.codex/` 目录复制到你的 Java 项目根目录
2. 在 AI 对话框中输入：

```text
请阅读 AGENTS.md 并使用 java-backend-team skill 来帮我开发
```

### 方式二：使用 Codex CLI

从项目根目录运行：

```bash
codex
```

然后在提示词中引用：

```text
Read AGENTS.md and use the java-backend-team skill.
```

## 💡 使用示例

### 1. 功能开发

```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
我需要实现一个用户注册功能，包括：
- 手机号注册
- 短信验证码校验
- 密码加密存储
- 返回 JWT Token

请用最小安全变更的方式实现。
```

### 2. Bug 修复

```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
订单列表查询接口偶尔出现慢查询，帮我定位根因并修复。
要求：
1. 先找到根本原因
2. 应用最小安全修复
3. 添加回归测试
```

### 3. 代码审查

```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
审查这次提交的代码变更，重点检查：
- 分层架构是否合理
- 空值和边界处理
- 事务边界和并发安全
- SQL 性能和安全风险
- API 兼容性
```

### 4. 测试编写

```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
为 OrderService.createOrder() 方法编写完整的单元测试，
包括正常场景、边界条件和异常场景。
```

### 5. 性能优化

```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
优化商品列表查询接口的性能，当前有 N+1 查询问题。
要求保持 API 兼容性，不影响现有调用方。
```

## 🎯 适用场景

| 场景 | 说明 |
|------|------|
| **新功能开发** | RESTful API、业务逻辑、数据库设计 |
| **Bug 修复** | 定位根因、最小化修复、添加测试 |
| **代码审查** | 架构、安全、性能、规范检查 |
| **重构优化** | 性能优化、代码简化、架构调整 |
| **测试编写** | 单元测试、集成测试、边界测试 |

## 🛠️ 支持的技术栈

### 核心框架
- Spring Boot 2.x / 3.x
- Spring MVC / WebFlux
- Spring Data JPA / MyBatis / MyBatis-Plus
- Spring Cloud（微服务）

### 数据存储
- MySQL / PostgreSQL / Oracle
- Redis（缓存、分布式锁）
- MongoDB / Elasticsearch

### 中间件
- RabbitMQ / RocketMQ / Kafka
- XXL-Job / Quartz
- Nacos / Apollo

### 安全与工具
- Spring Security / Sa-Token / JWT
- Hutool / Guava / Lombok
- MapStruct / Validation

## 📐 编码规范亮点

### 分层架构
```
Controller → Service → Manager/Domain Service → Repository/DAO
    ↓           ↓              ↓                      ↓
  请求处理   业务编排      可复用能力            数据持久化
```

### 对象类型
- **DTO/Request**：接收前端参数
- **VO/Response**：返回前端数据
- **Entity/DO/PO**：数据库实体
- **BO**：业务对象（内部流转）

### 安全规则
- ✅ 统一异常处理
- ✅ 事务边界控制
- ✅ SQL 防注入和性能优化
- ✅ 并发安全和幂等性设计
- ✅ 敏感信息脱敏

## ⚠️ 变更安全保障

### 高风险区域
以下模块变更需特别谨慎，AI 会主动提醒：
- 🔐 认证授权（登录、权限）
- 💰 支付订单（金额、状态）
- 🏢 多租户隔离
- 🔧 核心基础设施

### 兼容性原则
- 不随意修改 API 契约
- 不随意修改数据库表结构
- 不随意修改 MQ 消息格式
- 保持变更可回滚

## 📊 输出规范

每次任务完成后，AI 会提供：

1. **变更文件清单**
2. **变更内容说明**
3. **方案选择理由**
4. **风险与后续事项**
5. **验证建议**

示例输出：
```
## 变更总结

### 1. 变更文件
- OrderController.java：新增创建订单接口
- OrderService.java：实现订单创建业务逻辑
- OrderMapper.xml：添加订单插入 SQL

### 2. 变更说明
- 使用 @Transactional 保证事务一致性
- 添加库存扣减幂等性校验
- 使用 Redis 分布式锁防止重复下单

### 3. 方案理由
选择分布式锁而非数据库锁，因为：
- 性能更好，不阻塞数据库连接
- 支持跨服务场景
- 可设置过期时间防止死锁

### 4. 风险提示
- 需要确保 Redis 高可用
- 建议添加降级策略

### 5. 验证建议
mvn clean test
mvn spring-boot:run
curl -X POST http://localhost:8080/api/orders -d '{...}'
```

## 🔄 后续扩展

可拆分为更细粒度的子技能：

- `java-bugfix`：专注 Bug 定位和修复
- `java-code-review`：专注代码审查
- `java-test-writing`：专注测试用例编写
- `java-feature-implementation`：专注新功能开发
- `java-performance-optimization`：专注性能优化
- `java-refactoring`：专注代码重构

## 📚 参考规范

- [阿里巴巴 Java 开发手册](https://github.com/alibaba/p3c)
- [Google Java Style Guide](https://google.github.io/styleguide/javaguide.html)
- [Spring Boot 官方文档](https://spring.io/projects/spring-boot)
- [MyBatis 官方文档](https://mybatis.org/mybatis-3/)

## 🤝 贡献

欢迎提交 Issue 和 Pull Request 来完善这个技能包！

详细的贡献指南请查看 [CONTRIBUTING.md](CONTRIBUTING.md)。

### 贡献方向

- 📝 完善文档和示例
- 🔧 优化规则和最佳实践
- 🌐 添加新技术栈支持
- 🐛 报告和修复问题
- 💡 提出改进建议

## 📊 项目统计

- 📄 **文档数量**：9 个核心文档
- 📋 **代码规范**：130+ 条规则
- 💡 **使用示例**：15+ 个实际场景
- 🛠️ **技术栈支持**：20+ 个框架和工具
- ✅ **审查清单**：7 大类 40+ 项检查点

## 📖 完整文档列表

| 文档 | 说明 | 推荐阅读 |
|------|------|---------|
| [README.md](README.md) | 项目介绍和快速开始 | ⭐⭐⭐⭐⭐ |
| [AGENTS.md](AGENTS.md) | AI 工作规则（核心配置） | ⭐⭐⭐⭐⭐ |
| [SKILL.md](.codex/skills/java-backend-team/SKILL.md) | 技能详细说明 | ⭐⭐⭐⭐⭐ |
| [USAGE_EXAMPLES.md](USAGE_EXAMPLES.md) | 详细使用示例 | ⭐⭐⭐⭐ |
| [QUICK_REFERENCE.md](QUICK_REFERENCE.md) | 快速参考卡片 | ⭐⭐⭐⭐ |
| [CONTRIBUTING.md](CONTRIBUTING.md) | 贡献指南 | ⭐⭐⭐ |
| [CHANGELOG.md](CHANGELOG.md) | 更新日志 | ⭐⭐⭐ |

## 🔗 相关资源

### 官方文档
- [Spring Framework](https://spring.io/)
- [Spring Boot](https://spring.io/projects/spring-boot)
- [Spring Cloud](https://spring.io/projects/spring-cloud)
- [MyBatis](https://mybatis.org/mybatis-3/)
- [MyBatis-Plus](https://baomidou.com/)

### 编码规范
- [阿里巴巴 Java 开发手册](https://github.com/alibaba/p3c)
- [Google Java Style Guide](https://google.github.io/styleguide/javaguide.html)
- [Effective Java (第3版)](https://www.oreilly.com/library/view/effective-java/9780134686097/)

### 工具推荐
- [Alibaba Java Coding Guidelines (IDEA 插件)](https://plugins.jetbrains.com/plugin/10046-alibaba-java-coding-guidelines)
- [SonarLint (代码质量检查)](https://www.sonarlint.org/)
- [JRebel (热部署)](https://www.jrebel.com/)

## ❓ 常见问题

<details>
<summary><b>Q: 这个技能包适合我的项目吗？</b></summary>

**A:** 如果你的项目符合以下特征，这个技能包非常适合：
- 使用 Java 8+ 和 Spring Boot
- 采用分层架构（Controller-Service-Repository）
- 注重代码质量和安全性
- 团队协作开发
- 生产环境部署

</details>

<details>
<summary><b>Q: 如何自定义规则？</b></summary>

**A:** 你可以：
1. 直接修改 `AGENTS.md` 和 `SKILL.md` 文件
2. 添加项目特定的规范和约定
3. 在提示词中明确说明项目的特殊要求
4. Fork 本项目并根据团队需求定制

</details>

<details>
<summary><b>Q: 支持哪些 AI 工具？</b></summary>

**A:** 支持所有可以读取项目文件的 AI 编程助手：
- ✅ Windsurf
- ✅ Cursor
- ✅ GitHub Copilot
- ✅ Codex
- ✅ 其他支持自定义 Skill 的工具

</details>

<details>
<summary><b>Q: 如何更新到最新版本？</b></summary>

**A:** 
1. 查看 [CHANGELOG.md](CHANGELOG.md) 了解更新内容
2. 备份你的自定义修改
3. 重新运行 `install.sh` 或手动替换文件
4. 合并你的自定义内容

</details>

## 📄 许可证

本项目采用 [MIT License](LICENSE) 开源协议。

你可以自由地：
- ✅ 商业使用
- ✅ 修改
- ✅ 分发
- ✅ 私有使用

唯一的要求是保留版权声明和许可证声明。

## 🌟 Star History

如果这个项目对你有帮助，请给个 Star ⭐️ 支持一下！

## 💬 交流与反馈

- 💡 [提出建议](../../issues/new?labels=enhancement)
- 🐛 [报告问题](../../issues/new?labels=bug)
- 💬 [参与讨论](../../discussions)
- 📧 联系作者

---

<div align="center">

**让 AI 成为你的 Java 后端开发专家！** 🚀

Made with ❤️ by Java Backend Team

[⬆ 回到顶部](#java-后端团队技能包)

</div>
