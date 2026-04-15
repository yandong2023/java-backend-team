# Java Backend Team Skill

## 技能描述

这是一个专为 Java 后端团队设计的生产级代码开发技能包。适用于企业级 Java 项目的功能开发、Bug 修复、代码审查和测试编写。

## 核心原则

1. **稳定性优先**：所有变更必须以最小风险为前提
2. **可审查性**：保持变更范围小、逻辑清晰、易于回滚
3. **架构一致性**：遵循项目既有的分层架构和编码规范
4. **业务导向**：代码命名和设计应体现业务语义

## 适用场景

### 功能开发
- 新增业务功能模块
- 扩展现有业务能力
- API 接口开发
- 数据库表设计与 ORM 映射

### Bug 修复
- 定位根因，避免治标不治本
- 优先上游修复，避免下游补丁
- 添加回归测试防止复现

### 代码审查
重点检查：
- 分层架构是否合理
- 空值和边界处理
- 事务边界和并发安全
- SQL 性能和安全风险
- API 兼容性

### 测试编写
- 单元测试（Service/Manager 层）
- 集成测试（Controller/Repository 层）
- 边界条件和异常场景覆盖

## 技术栈支持

### 核心框架
- Spring Boot / Spring MVC
- Spring Data JPA / MyBatis / MyBatis-Plus
- Spring Cloud（微服务场景）

### 数据访问
- MySQL / PostgreSQL / Oracle
- Redis（缓存、分布式锁）
- MongoDB（文档存储）
- Elasticsearch（搜索引擎）

### 中间件
- RabbitMQ / RocketMQ / Kafka（消息队列）
- XXL-Job / Quartz（定时任务）
- Nacos / Apollo（配置中心）

### 安全与鉴权
- Spring Security
- Sa-Token
- JWT
- OAuth2

### 工具库
- Hutool / Guava（工具类）
- Lombok（代码简化）
- MapStruct（对象映射）
- Validation（参数校验）

## 编码规范

### 命名规范
- 类名：大驼峰，体现业务含义（如 `OrderService`、`UserController`）
- 方法名：小驼峰，动词开头（如 `createOrder`、`getUserById`）
- 常量：全大写下划线分隔（如 `MAX_RETRY_COUNT`）
- 包名：全小写，按功能模块划分

### 分层职责

```
Controller 层
├─ 请求参数解析和基础校验
├─ 调用 Service 层编排业务
├─ 构造响应对象（VO/Response）
└─ 不包含复杂业务逻辑

Service 层
├─ 业务流程编排
├─ 事务边界控制
├─ 调用 Manager/Domain Service
└─ 核心业务逻辑实现

Manager / Domain Service 层
├─ 可复用的业务能力
├─ 领域模型封装
└─ 跨 Service 的通用逻辑

Repository / DAO / Mapper 层
├─ 数据持久化操作
├─ SQL 语句编写
└─ 不包含业务规则
```

### 对象类型约定
- **DTO / Request**：接收前端请求参数
- **VO / Response**：返回给前端的视图对象
- **Entity / DO / PO**：数据库实体对象
- **BO**：业务对象，用于 Service 层内部流转
- **Converter / Mapper**：对象转换工具类

### 异常处理
- 使用统一异常处理机制（`@ControllerAdvice`）
- 自定义业务异常继承 `RuntimeException`
- 异常信息应对用户友好，对开发者详细
- 避免吞异常或打印后继续执行

### 事务管理
- Service 层方法添加 `@Transactional`
- 注意事务传播行为（REQUIRED / REQUIRES_NEW）
- 避免大事务，拆分长流程
- 异步操作和 MQ 发送放在事务外

### SQL 优化
- 避免 N+1 查询问题
- 合理使用索引
- 分页查询必须有排序字段
- 禁止全表扫描和全表更新
- 慎用 `SELECT *`

### 并发安全
- 共享资源访问加锁（分布式锁 / 数据库锁）
- 幂等性设计（去重表 / 状态机）
- 避免线程不安全的工具类（如 `SimpleDateFormat`）

### 日志规范
- 关键业务节点记录 INFO 日志
- 异常必须记录 ERROR 日志并附带堆栈
- 敏感信息脱敏（手机号、身份证、密码）
- 避免日志打印过多影响性能

## 变更安全规则

### 高风险区域
以下模块变更需特别谨慎：
- 认证授权（登录、权限）
- 支付订单（金额计算、状态流转）
- 多租户隔离（数据隔离逻辑）
- 核心共享基础设施（公共配置、工具类）

### 兼容性保障
- 不随意修改 API 契约（请求/响应结构）
- 不随意修改数据库表结构
- 不随意修改 MQ 消息格式
- 不随意重命名公共类、方法、包名

### 变更范围控制
- 只修改与任务直接相关的文件
- 不进行无关的重构
- 不引入不必要的新抽象
- 保持变更可回滚

## 测试与验证

### 验证步骤
1. 编译构建：`mvn clean compile`
2. 单元测试：`mvn test`
3. 集成测试：`mvn verify`
4. 静态检查：`mvn checkstyle:check`
5. 本地启动验证

### 测试覆盖要求
- 核心业务逻辑必须有单元测试
- 新增 API 必须有集成测试
- Bug 修复必须有回归测试
- 边界条件和异常场景需覆盖

## 输出要求

每次完成任务后，必须报告：

1. **变更文件清单**：列出所有修改的文件
2. **变更内容说明**：简述每个文件的改动点
3. **方案选择理由**：为什么选择这种实现方式
4. **风险与后续**：潜在风险点和需要跟进的事项
5. **验证情况**：已执行的验证或建议执行的命令

## 最佳实践

### 代码可读性
- 方法长度控制在 50 行以内
- 嵌套层级不超过 3 层
- 复杂逻辑添加注释说明
- 使用有意义的变量名

### 性能优化
- 合理使用缓存（Redis）
- 批量操作替代循环单条
- 异步处理耗时操作
- 数据库连接池合理配置

### 安全防护
- 所有外部输入必须校验
- SQL 使用参数化查询防注入
- 敏感操作记录审计日志
- API 接口做好限流防刷

### 可维护性
- 复用现有工具类和组件
- 避免重复造轮子
- 保持代码风格一致
- 及时清理无用代码

## 技能路由

当遇到以下场景时，优先使用本技能：
- Java 后端功能实现
- Spring Boot 项目开发
- MyBatis / JPA 数据访问
- RESTful API 开发
- 企业级系统架构设计

## 扩展建议

后续可拆分为更细粒度的子技能：
- `java-bugfix`：专注 Bug 定位和修复
- `java-code-review`：专注代码审查
- `java-test-writing`：专注测试用例编写
- `java-feature-implementation`：专注新功能开发
- `java-performance-optimization`：专注性能优化
- `java-refactoring`：专注代码重构

## 常见问题处理模式

### N+1 查询问题
**识别**：循环中执行数据库查询
**解决**：
- 使用 JOIN 查询一次性获取
- 使用 MyBatis-Plus 的 `@TableField(exist = false)` + 批量查询
- 使用 JPA 的 `@EntityGraph` 或 `fetch join`

### 并发超卖问题
**识别**：库存扣减、余额扣减等场景
**解决**：
- 乐观锁：使用 `@Version` 字段
- 悲观锁：`SELECT ... FOR UPDATE`
- 分布式锁：Redis `SETNX` + 过期时间
- 数据库约束：库存字段添加 `CHECK` 约束

### 缓存问题
**缓存穿透**：查询不存在的数据
- 解决：缓存空值、布隆过滤器

**缓存击穿**：热点数据过期
- 解决：互斥锁、永不过期

**缓存雪崩**：大量缓存同时过期
- 解决：过期时间加随机值、缓存预热

### 事务失效问题
**常见原因**：
- 方法非 public
- 类内部调用（self-invocation）
- 异常被捕获未抛出
- 数据库引擎不支持事务

**解决**：
- 确保方法是 public
- 注入自身或使用 `AopContext.currentProxy()`
- 异常需要抛出或手动回滚
- 使用 InnoDB 引擎

### 内存泄漏问题
**常见原因**：
- ThreadLocal 未清理
- 静态集合持有对象引用
- 监听器未注销
- 数据库连接未关闭

**解决**：
- ThreadLocal 在 finally 中 remove()
- 及时清理静态集合
- 使用 try-with-resources
- 使用连接池管理

## 代码示例模板

### Controller 层模板
```java
@RestController
@RequestMapping("/api/orders")
@Slf4j
public class OrderController {
    
    @Autowired
    private OrderService orderService;
    
    @PostMapping
    public Result<OrderVO> createOrder(@RequestBody @Valid CreateOrderRequest request) {
        log.info("创建订单请求: {}", request);
        OrderVO orderVO = orderService.createOrder(request);
        return Result.success(orderVO);
    }
    
    @GetMapping("/{id}")
    public Result<OrderVO> getOrder(@PathVariable Long id) {
        OrderVO orderVO = orderService.getOrderById(id);
        return Result.success(orderVO);
    }
}
```

### Service 层模板
```java
@Service
@Slf4j
public class OrderServiceImpl implements OrderService {
    
    @Autowired
    private OrderMapper orderMapper;
    
    @Autowired
    private ProductService productService;
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public OrderVO createOrder(CreateOrderRequest request) {
        // 1. 参数校验
        validateRequest(request);
        
        // 2. 业务逻辑
        Product product = productService.getById(request.getProductId());
        if (product.getStock() < request.getQuantity()) {
            throw new BusinessException("库存不足");
        }
        
        // 3. 数据持久化
        Order order = buildOrder(request, product);
        orderMapper.insert(order);
        
        // 4. 后续处理
        productService.deductStock(request.getProductId(), request.getQuantity());
        
        log.info("订单创建成功: {}", order.getId());
        return convertToVO(order);
    }
    
    private void validateRequest(CreateOrderRequest request) {
        // 业务校验逻辑
    }
    
    private Order buildOrder(CreateOrderRequest request, Product product) {
        // 构建订单对象
        return new Order();
    }
    
    private OrderVO convertToVO(Order order) {
        // 对象转换
        return new OrderVO();
    }
}
```

### 异常处理模板
```java
@RestControllerAdvice
@Slf4j
public class GlobalExceptionHandler {
    
    @ExceptionHandler(BusinessException.class)
    public Result<Void> handleBusinessException(BusinessException e) {
        log.warn("业务异常: {}", e.getMessage());
        return Result.fail(e.getCode(), e.getMessage());
    }
    
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public Result<Void> handleValidationException(MethodArgumentNotValidException e) {
        String message = e.getBindingResult().getFieldError().getDefaultMessage();
        log.warn("参数校验失败: {}", message);
        return Result.fail(ResultCode.PARAM_ERROR, message);
    }
    
    @ExceptionHandler(Exception.class)
    public Result<Void> handleException(Exception e) {
        log.error("系统异常", e);
        return Result.fail(ResultCode.SYSTEM_ERROR, "系统异常，请稍后重试");
    }
}
```

### 分布式锁模板
```java
@Service
@Slf4j
public class StockService {
    
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    
    public void deductStock(Long productId, Integer quantity) {
        String lockKey = "lock:stock:" + productId;
        String lockValue = UUID.randomUUID().toString();
        
        try {
            // 获取锁
            Boolean locked = redisTemplate.opsForValue()
                .setIfAbsent(lockKey, lockValue, 10, TimeUnit.SECONDS);
            
            if (!locked) {
                throw new BusinessException("系统繁忙，请稍后重试");
            }
            
            // 业务逻辑
            doDeductStock(productId, quantity);
            
        } finally {
            // 释放锁（Lua脚本保证原子性）
            String script = "if redis.call('get', KEYS[1]) == ARGV[1] then " +
                           "return redis.call('del', KEYS[1]) else return 0 end";
            redisTemplate.execute(new DefaultRedisScript<>(script, Long.class),
                Collections.singletonList(lockKey), lockValue);
        }
    }
    
    private void doDeductStock(Long productId, Integer quantity) {
        // 实际扣减库存逻辑
    }
}
```

### 缓存使用模板
```java
@Service
@Slf4j
public class ProductService {
    
    @Autowired
    private ProductMapper productMapper;
    
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    
    private static final String CACHE_KEY_PREFIX = "product:";
    private static final long CACHE_TTL = 600; // 10分钟
    
    public ProductVO getById(Long id) {
        // 1. 查询缓存
        String cacheKey = CACHE_KEY_PREFIX + id;
        ProductVO cached = (ProductVO) redisTemplate.opsForValue().get(cacheKey);
        if (cached != null) {
            log.debug("命中缓存: {}", id);
            return cached;
        }
        
        // 2. 查询数据库
        Product product = productMapper.selectById(id);
        if (product == null) {
            // 缓存空值，防止缓存穿透
            redisTemplate.opsForValue().set(cacheKey, new ProductVO(), 60, TimeUnit.SECONDS);
            return null;
        }
        
        // 3. 写入缓存
        ProductVO vo = convertToVO(product);
        // 过期时间加随机值，防止缓存雪崩
        long ttl = CACHE_TTL + new Random().nextInt(60);
        redisTemplate.opsForValue().set(cacheKey, vo, ttl, TimeUnit.SECONDS);
        
        return vo;
    }
    
    @CacheEvict(value = "product", key = "#id")
    public void updateProduct(Long id, UpdateProductRequest request) {
        // 更新逻辑
        productMapper.updateById(buildProduct(request));
    }
    
    private ProductVO convertToVO(Product product) {
        return new ProductVO();
    }
    
    private Product buildProduct(UpdateProductRequest request) {
        return new Product();
    }
}
```

## 性能优化检查清单

### 数据库层面
- [ ] 是否添加了必要的索引
- [ ] 是否避免了 N+1 查询
- [ ] 是否使用了分页查询
- [ ] 是否避免了 `SELECT *`
- [ ] 是否使用了批量操作
- [ ] 是否避免了全表扫描
- [ ] 是否使用了合适的连接方式（INNER/LEFT JOIN）

### 缓存层面
- [ ] 是否缓存了热点数据
- [ ] 缓存 TTL 是否合理
- [ ] 是否处理了缓存穿透/击穿/雪崩
- [ ] 是否及时更新/删除缓存

### 代码层面
- [ ] 是否避免了循环中的数据库操作
- [ ] 是否使用了异步处理耗时操作
- [ ] 是否合理使用了线程池
- [ ] 是否避免了不必要的对象创建
- [ ] 是否使用了合适的集合类型

### 并发层面
- [ ] 是否使用了合适的锁粒度
- [ ] 是否避免了死锁
- [ ] 是否设计了幂等性
- [ ] 是否处理了并发冲突

## 安全检查清单

### 输入验证
- [ ] 是否校验了所有外部输入
- [ ] 是否使用了 `@Valid` 注解
- [ ] 是否校验了文件上传类型和大小
- [ ] 是否过滤了特殊字符

### SQL 安全
- [ ] 是否使用了参数化查询
- [ ] 是否避免了 SQL 拼接
- [ ] 是否限制了查询结果数量

### 认证授权
- [ ] 是否验证了用户身份
- [ ] 是否检查了操作权限
- [ ] 是否防止了越权访问
- [ ] Token 是否设置了过期时间

### 数据安全
- [ ] 敏感数据是否加密存储
- [ ] 日志是否脱敏
- [ ] 是否避免了敏感信息泄露
- [ ] 是否记录了审计日志

### 接口安全
- [ ] 是否实现了限流
- [ ] 是否防止了重放攻击
- [ ] 是否使用了 HTTPS
- [ ] 是否设置了 CORS 策略

## 参考规范

- [阿里巴巴 Java 开发手册](https://github.com/alibaba/p3c)
- [Google Java Style Guide](https://google.github.io/styleguide/javaguide.html)
- [Spring Boot 官方文档](https://spring.io/projects/spring-boot)
- [MyBatis 官方文档](https://mybatis.org/mybatis-3/)
- [Effective Java (第3版)](https://www.oreilly.com/library/view/effective-java/9780134686097/)

---

**版本**: 1.0.0  
**最后更新**: 2026-04-15
