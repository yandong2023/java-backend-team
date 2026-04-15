# 快速参考卡片

> 一页纸快速查阅 Java 后端团队技能包的核心要点

## 🚀 快速开始

### 安装
```bash
# 方法 1: 使用安装脚本
./install.sh /path/to/your/java/project

# 方法 2: 手动复制
cp AGENTS.md /path/to/your/project/
cp -r .codex /path/to/your/project/
```

### 使用
在 AI 对话框中输入：
```text
请阅读 AGENTS.md 并使用 java-backend-team skill 来帮我开发
```

---

## 📐 分层架构

```
┌─────────────┐
│ Controller  │ → 请求解析、参数校验、响应构造
├─────────────┤
│  Service    │ → 业务编排、事务控制、核心逻辑
├─────────────┤
│  Manager    │ → 可复用业务能力、领域服务
├─────────────┤
│ Repository  │ → 数据持久化、SQL 执行
└─────────────┘
```

### 对象类型
- **Request/DTO** → 接收前端参数
- **Response/VO** → 返回前端数据
- **Entity/DO/PO** → 数据库实体
- **BO** → 业务对象（内部流转）

---

## ✅ 核心原则

| 原则 | 说明 |
|------|------|
| **最小变更** | 只修改必要的代码，避免过度重构 |
| **架构一致** | 遵循现有分层架构和编码规范 |
| **易于审查** | 保持变更清晰、逻辑简单 |
| **业务导向** | 命名和设计体现业务含义 |
| **安全第一** | 防注入、防并发、防泄漏 |

---

## 🔒 高风险区域

修改以下模块时 AI 会特别提醒：

- 🔐 **认证授权**（登录、权限）
- 💰 **支付订单**（金额、状态）
- 🏢 **多租户隔离**
- 🔧 **核心基础设施**

---

## 📝 常用提示词模板

### 功能开发
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
实现 [功能名称]，需求：
1. [需求1]
2. [需求2]
要求：最小安全变更、添加测试、详细日志
```

### Bug 修复
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
[问题描述]
要求：
1. 先定位根因
2. 最小安全修复
3. 添加回归测试
```

### 代码审查
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
审查以下代码，检查：
- 分层架构
- 空值处理
- 事务安全
- SQL 性能
- API 兼容性
[粘贴代码]
```

### 性能优化
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。
优化 [接口/方法] 的性能问题：
- 当前问题：[描述]
- 要求：保持兼容性、添加性能对比
```

---

## 🛡️ 安全检查清单

- [ ] 参数校验（@Valid、@NotNull）
- [ ] SQL 防注入（参数化查询）
- [ ] 权限校验（@PreAuthorize）
- [ ] 敏感信息脱敏（日志、响应）
- [ ] 事务边界正确
- [ ] 并发安全（锁、幂等）
- [ ] 异常处理完善

---

## ⚡ 性能优化检查

- [ ] 避免 N+1 查询
- [ ] 使用分页查询
- [ ] 添加数据库索引
- [ ] 使用缓存（Redis）
- [ ] 批量操作代替循环
- [ ] 异步处理耗时任务
- [ ] 连接池配置合理

---

## 🧪 测试要求

| 测试类型 | 覆盖范围 |
|---------|---------|
| **单元测试** | Service/Manager 核心业务逻辑 |
| **集成测试** | Controller API 完整流程 |
| **边界测试** | 空值、边界值、异常场景 |

---

## 📊 代码质量标准

| 指标 | 要求 |
|------|------|
| **方法长度** | < 50 行 |
| **嵌套层级** | ≤ 3 层 |
| **圈复杂度** | < 10 |
| **测试覆盖率** | > 80% |

---

## 🔧 常用注解速查

### Spring MVC
```java
@RestController          // REST 控制器
@RequestMapping("/api")  // 路径映射
@GetMapping             // GET 请求
@PostMapping            // POST 请求
@RequestBody            // 请求体
@RequestParam           // 请求参数
@PathVariable           // 路径变量
@Valid                  // 参数校验
```

### 事务管理
```java
@Transactional                    // 事务控制
@Transactional(readOnly = true)   // 只读事务
@Transactional(propagation = REQUIRES_NEW)  // 新事务
```

### 参数校验
```java
@NotNull        // 不能为 null
@NotBlank       // 不能为空字符串
@Size(min, max) // 长度限制
@Min / @Max     // 数值范围
@Email          // 邮箱格式
@Pattern        // 正则匹配
```

### 缓存
```java
@Cacheable      // 查询缓存
@CachePut       // 更新缓存
@CacheEvict     // 删除缓存
```

---

## 🐛 常见问题速查

| 问题 | 原因 | 解决方案 |
|------|------|---------|
| **N+1 查询** | 循环查询关联数据 | 使用 JOIN 或批量查询 |
| **慢查询** | 缺少索引、全表扫描 | 添加索引、优化 SQL |
| **超卖** | 并发扣库存 | 乐观锁或分布式锁 |
| **内存泄漏** | ThreadLocal 未清理 | finally 中 remove() |
| **事务失效** | 方法非 public 或自调用 | 改为 public、注入自身 |
| **缓存穿透** | 查询不存在的数据 | 缓存空值、布隆过滤器 |

---

## 📚 参考规范

- [阿里巴巴 Java 开发手册](https://github.com/alibaba/p3c)
- [Google Java Style Guide](https://google.github.io/styleguide/javaguide.html)
- [Spring Boot 文档](https://spring.io/projects/spring-boot)
- [MyBatis 文档](https://mybatis.org/mybatis-3/)

---

## 🔗 相关文档

| 文档 | 说明 |
|------|------|
| [README.md](README.md) | 项目介绍和使用方法 |
| [AGENTS.md](AGENTS.md) | AI 工作规则（核心） |
| [SKILL.md](.codex/skills/java-backend-team/SKILL.md) | 技能详细说明 |
| [USAGE_EXAMPLES.md](USAGE_EXAMPLES.md) | 详细使用示例 |
| [CONTRIBUTING.md](CONTRIBUTING.md) | 贡献指南 |
| [CHANGELOG.md](CHANGELOG.md) | 更新日志 |

---

## 💡 小贴士

1. **提示词要具体**：明确需求、技术栈、约束条件
2. **分步骤进行**：复杂任务拆分为多个小步骤
3. **及时反馈**：不符合预期时及时指出并调整
4. **保持沟通**：说明项目特殊规范和约定
5. **验证结果**：生成代码后进行测试验证

---

**打印本页，贴在显示器旁边！** 📌
