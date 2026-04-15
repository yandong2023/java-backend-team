# Java 后端团队技能包使用示例

本文档提供了详细的使用示例，帮助你快速上手 Java 后端团队技能包。

## 📋 目录

- [快速开始](#快速开始)
- [功能开发示例](#功能开发示例)
- [Bug 修复示例](#bug-修复示例)
- [代码审查示例](#代码审查示例)
- [性能优化示例](#性能优化示例)
- [测试编写示例](#测试编写示例)

---

## 快速开始

### 1. 安装配置

将本技能包复制到你的 Java 项目根目录：

```bash
# 复制 AGENTS.md 到项目根目录
cp AGENTS.md /path/to/your/java/project/

# 复制 .codex 目录到项目根目录
cp -r .codex /path/to/your/java/project/
```

### 2. 基本使用

在 AI 对话框中输入：

```text
请阅读 AGENTS.md 并使用 java-backend-team skill 来帮我开发
```

---

## 功能开发示例

### 示例 1：用户注册功能

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

我需要实现一个用户注册功能，需求如下：
1. 支持手机号注册
2. 发送短信验证码（6位数字）
3. 验证码 5 分钟有效期
4. 密码使用 BCrypt 加密
5. 注册成功后返回 JWT Token
6. 手机号不能重复注册

请按照分层架构实现，包括：
- UserController（接口层）
- UserService（业务层）
- UserRepository（数据访问层）
- RegisterRequest（请求对象）
- RegisterResponse（响应对象）
- User（实体类）

要求：
- 使用 Spring Boot + MyBatis-Plus
- 添加参数校验
- 统一异常处理
- 添加日志记录
```

**预期输出：**
AI 会生成完整的分层代码，包括：
- Controller 层的请求处理
- Service 层的业务逻辑
- 短信验证码的 Redis 缓存
- 密码加密和 JWT 生成
- 参数校验注解
- 异常处理

---

### 示例 2：订单创建功能

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

实现订单创建功能，需求：
1. 创建订单（订单号自动生成）
2. 扣减商品库存（需要考虑并发）
3. 计算订单金额（商品价格 * 数量）
4. 创建订单明细
5. 使用分布式锁防止重复下单
6. 整个流程在一个事务中

技术要求：
- 使用 @Transactional 保证事务
- 使用 Redis 分布式锁
- 幂等性设计
- 库存扣减使用乐观锁
- 添加详细日志
```

---

### 示例 3：商品列表查询

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

实现商品列表查询接口，需求：
1. 支持分页查询
2. 支持按类目筛选
3. 支持按价格区间筛选
4. 支持按销量/价格排序
5. 返回商品基本信息和库存

要求：
- 使用 MyBatis-Plus 分页插件
- 避免 N+1 查询
- 添加 Redis 缓存（TTL 5分钟）
- 参数校验
```

---

## Bug 修复示例

### 示例 1：慢查询问题

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

订单列表查询接口响应很慢（3-5秒），SQL 如下：

SELECT * FROM orders o 
LEFT JOIN order_items oi ON o.id = oi.order_id
WHERE o.user_id = #{userId}
ORDER BY o.create_time DESC

请帮我：
1. 分析慢查询原因
2. 提供优化方案
3. 修改代码实现
4. 添加索引建议
5. 保持 API 兼容性
```

**预期分析：**
- 使用了 `SELECT *`
- 可能存在 N+1 查询
- 缺少索引
- 未使用分页

---

### 示例 2：并发问题

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

库存扣减接口在高并发下出现超卖问题，当前代码：

```java
public void deductStock(Long productId, Integer quantity) {
    Product product = productMapper.selectById(productId);
    if (product.getStock() >= quantity) {
        product.setStock(product.getStock() - quantity);
        productMapper.updateById(product);
    } else {
        throw new BusinessException("库存不足");
    }
}
```

请帮我：
1. 分析并发问题原因
2. 提供解决方案（数据库锁 vs 分布式锁）
3. 修复代码
4. 添加单元测试验证
```

---

### 示例 3：内存泄漏

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

应用运行一段时间后内存持续增长，怀疑是 ThreadLocal 使用不当。

当前代码在 Filter 中设置用户信息：
```java
public class UserContextFilter implements Filter {
    private static ThreadLocal<User> userHolder = new ThreadLocal<>();
    
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) {
        User user = getUserFromToken(request);
        userHolder.set(user);
        chain.doFilter(request, response);
    }
}
```

请帮我：
1. 分析内存泄漏原因
2. 提供修复方案
3. 给出最佳实践建议
```

---

## 代码审查示例

### 示例 1：全面审查

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

审查以下代码，重点检查：
1. 分层架构是否合理
2. 空值和边界处理
3. 事务边界和并发安全
4. SQL 性能和安全风险
5. API 兼容性

[粘贴代码]

请提供详细的审查报告，包括：
- 发现的问题
- 严重程度（高/中/低）
- 修改建议
- 最佳实践建议
```

---

### 示例 2：安全审查

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

从安全角度审查以下代码：
1. SQL 注入风险
2. XSS 攻击风险
3. 敏感信息泄露
4. 权限校验
5. 参数校验

[粘贴代码]
```

---

## 性能优化示例

### 示例 1：N+1 查询优化

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

优化以下代码的 N+1 查询问题：

```java
public List<OrderVO> getOrderList(Long userId) {
    List<Order> orders = orderMapper.selectByUserId(userId);
    return orders.stream().map(order -> {
        OrderVO vo = new OrderVO();
        BeanUtils.copyProperties(order, vo);
        // N+1 查询
        List<OrderItem> items = orderItemMapper.selectByOrderId(order.getId());
        vo.setItems(items);
        return vo;
    }).collect(Collectors.toList());
}
```

要求：
1. 使用 JOIN 或批量查询优化
2. 保持代码可读性
3. 添加性能对比说明
```

---

### 示例 2：缓存优化

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

为商品详情接口添加 Redis 缓存，要求：
1. 缓存热点数据（访问量大的商品）
2. TTL 设置为 10 分钟
3. 缓存更新策略（商品信息修改时）
4. 处理缓存穿透、击穿、雪崩
5. 使用 Spring Cache 注解

当前代码：
```java
public ProductVO getProductDetail(Long productId) {
    Product product = productMapper.selectById(productId);
    return convertToVO(product);
}
```
```

---

## 测试编写示例

### 示例 1：单元测试

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

为以下 Service 方法编写完整的单元测试：

```java
@Service
public class OrderService {
    @Transactional
    public Order createOrder(CreateOrderRequest request) {
        // 1. 校验商品库存
        Product product = productService.getById(request.getProductId());
        if (product.getStock() < request.getQuantity()) {
            throw new BusinessException("库存不足");
        }
        
        // 2. 扣减库存
        productService.deductStock(request.getProductId(), request.getQuantity());
        
        // 3. 创建订单
        Order order = new Order();
        order.setOrderNo(generateOrderNo());
        order.setUserId(request.getUserId());
        order.setTotalAmount(product.getPrice().multiply(new BigDecimal(request.getQuantity())));
        orderMapper.insert(order);
        
        return order;
    }
}
```

要求：
1. 使用 JUnit 5 + Mockito
2. 覆盖正常场景
3. 覆盖异常场景（库存不足）
4. 覆盖边界条件
5. Mock 依赖的 Service 和 Mapper
```

---

### 示例 2：集成测试

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

为用户注册接口编写集成测试：

```java
@PostMapping("/api/users/register")
public Result<RegisterResponse> register(@RequestBody @Valid RegisterRequest request) {
    return Result.success(userService.register(request));
}
```

要求：
1. 使用 @SpringBootTest
2. 测试完整的请求-响应流程
3. 测试参数校验
4. 测试业务异常（手机号已存在）
5. 使用 H2 内存数据库
6. 测试后清理数据
```

---

### 示例 3：性能测试

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

为商品列表查询接口编写性能测试：

要求：
1. 使用 JMH 或 JUnit 5
2. 测试不同数据量下的性能（100/1000/10000条）
3. 对比优化前后的性能
4. 生成性能报告
```

---

## 高级场景示例

### 示例 1：分布式事务

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

实现一个跨服务的下单流程，涉及：
1. 订单服务：创建订单
2. 库存服务：扣减库存
3. 积分服务：增加积分

要求：
1. 使用 Seata AT 模式保证分布式事务
2. 考虑服务调用失败的回滚
3. 添加详细日志
4. 幂等性设计
```

---

### 示例 2：消息队列

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

实现订单支付成功后的异步处理：
1. 发送 MQ 消息（RabbitMQ）
2. 消费者处理：发送短信、增加积分、更新统计
3. 消息重试机制
4. 死信队列处理

要求：
1. 保证消息可靠性
2. 幂等性处理
3. 异常处理和日志
```

---

### 示例 3：定时任务

**提示词：**
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

实现订单自动取消定时任务：
1. 每分钟扫描超时未支付的订单（30分钟）
2. 自动取消订单
3. 恢复库存
4. 使用 XXL-Job 分布式调度

要求：
1. 分页处理，避免一次加载过多数据
2. 幂等性设计
3. 异常处理
4. 详细日志
```

---

## 常见问题

### Q1: AI 生成的代码不符合项目规范怎么办？

**A:** 在提示词中明确说明你的项目规范，例如：
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

注意：我们项目使用的是：
- 统一响应格式：CommonResult<T>
- 异常类：BizException
- 日志框架：Logback + MDC
- 命名规范：阿里巴巴规范

请按照这些规范生成代码。
```

---

### Q2: 如何让 AI 只修改特定文件？

**A:** 在提示词中明确指定：
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

只修改 UserService.java 文件，不要改动其他文件。
```

---

### Q3: 如何让 AI 提供多种方案？

**A:** 明确要求对比：
```text
请阅读 AGENTS.md 并使用 java-backend-team skill。

请提供两种解决方案：
1. 使用数据库悲观锁
2. 使用 Redis 分布式锁

并对比两种方案的优缺点、适用场景。
```

---

## 最佳实践建议

### 1. 提示词要具体明确
- ❌ "帮我写个用户注册功能"
- ✅ "实现用户注册功能，包括手机号校验、短信验证码、密码加密、JWT Token 生成"

### 2. 说明技术栈和约束
- 明确使用的框架版本
- 说明项目规范和约定
- 指出需要避免的做法

### 3. 分步骤进行复杂任务
- 先让 AI 分析问题
- 再让 AI 提供方案
- 最后让 AI 实现代码

### 4. 及时反馈和调整
- 如果生成的代码不符合预期，及时指出
- 提供具体的修改建议
- 逐步优化到满意为止

---

## 总结

本技能包通过 `AGENTS.md` 和 `SKILL.md` 定义了详细的规则和最佳实践，能够帮助 AI 生成更符合企业级 Java 后端项目要求的代码。

关键要点：
- ✅ 使用明确的提示词
- ✅ 遵循分层架构
- ✅ 注重代码安全和性能
- ✅ 保持变更最小化
- ✅ 添加完善的测试

祝你使用愉快！🚀
