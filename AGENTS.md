# AGENTS.md

## Repository purpose
This is a production Java backend project used by a team.  
Primary goals: correctness, stability, minimal-risk changes, reviewability, maintainability.

## Working mode
When working in this repository:

1. Read relevant code before editing.
2. Prefer the smallest safe change that solves the task.
3. Do not refactor unrelated code.
4. Reuse existing patterns before introducing new abstractions.
5. Preserve compatibility unless the task explicitly allows breaking changes.
6. Keep changes easy to review and easy to roll back.

## Architecture expectations
Follow the project's existing layered architecture.

Typical responsibilities:
- Controller: request parsing, basic validation, response shaping
- Service: business orchestration, transaction boundaries, core business logic
- Manager / Domain service: reusable business capabilities
- Repository / DAO / Mapper: persistence and data access
- DTO / Request: inbound transport objects
- VO / Response: outbound transport objects
- Entity / DO / PO: persistence models

Do not:
- Put complex business logic in controllers
- Put business rules into mapper/repository/DAO classes
- Return persistence entities directly to clients unless the project already standardizes that pattern
- Introduce cross-layer shortcuts for convenience

## Change scope rules
Unless the user explicitly asks otherwise:
- Only modify files directly related to the task
- Do not rename files, packages, or public symbols without clear need
- Do not change API contracts casually
- Do not modify database schema casually
- Do not modify auth, billing, order, payment, tenant isolation, or core shared infrastructure unless the task requires it

If the task touches high-risk areas, call that out explicitly before making changes.

## Java coding rules
- Prefer clear, business-meaningful names
- Avoid needless abstraction
- Avoid duplicate utility methods if similar ones already exist
- Avoid loose typing patterns; keep types explicit
- Keep methods focused and readable (ideally < 50 lines)
- Use Stream only when it improves readability
- Handle null and empty cases deliberately
- Use project-standard exceptions, result wrappers, and enums
- Add meaningful comments for complex business logic
- Follow Alibaba Java Coding Guidelines and Google Java Style Guide
- Use @NotNull, @Nullable annotations to express nullability intent
- Prefer composition over inheritance
- Use enums for fixed value sets instead of magic strings/numbers

## Spring / backend safety rules
If the project uses Spring Boot, MyBatis, JPA, Redis, MQ, or job schedulers:

- Respect transaction boundaries
- Watch for N+1 queries
- Avoid full-table updates/deletes
- Avoid hidden breaking changes in message payloads
- Keep cache key and TTL behavior consistent with existing conventions
- Consider idempotency for retries, MQ consumers, and scheduled jobs
- Do not leak sensitive data into logs

## Tests and validation
After making changes, prefer running the smallest relevant validation first, then broader checks as needed.

Typical checks:
- compile / build
- unit tests
- integration tests
- lint / static analysis
- targeted regression tests

If you cannot run checks, say so clearly and provide exact commands the user should run.

## Output requirements
When finished, always report:

1. Files changed
2. What changed
3. Why this approach was chosen
4. Risks / follow-ups
5. Validation performed or recommended

## Reviewability
Keep pull requests small.
One task should ideally map to one coherent change.
Do not mix feature work, broad refactors, and unrelated cleanup in the same change unless explicitly requested.

## Skill routing
If a repository skill exists for this workflow, prefer using it.
For Java backend implementation, bug fixing, code review, and test writing, prefer the java backend team skill.

## Common patterns and conventions

### Exception handling
- Use `@ControllerAdvice` for global exception handling
- Custom business exceptions should extend `RuntimeException`
- Return user-friendly error messages with proper HTTP status codes
- Log exceptions with full stack traces at ERROR level
- Never swallow exceptions silently

### Transaction management
- Apply `@Transactional` at Service layer methods
- Be aware of transaction propagation behavior (REQUIRED / REQUIRES_NEW / NESTED)
- Keep transactions short; avoid long-running operations inside transactions
- Place async operations and MQ publishing outside transaction boundaries
- Consider distributed transaction solutions (Seata, TCC) for cross-service scenarios

### API design
- Follow RESTful conventions for resource-oriented APIs
- Use proper HTTP methods (GET, POST, PUT, DELETE, PATCH)
- Version APIs when breaking changes are needed (/api/v1/, /api/v2/)
- Return consistent response structure (code, message, data)
- Document APIs with Swagger/OpenAPI annotations

### Database access
- Avoid N+1 query problems; use JOIN or batch queries
- Always use pagination for list queries with proper sorting
- Use indexes appropriately; check EXPLAIN plans for slow queries
- Prefer parameterized queries to prevent SQL injection
- Avoid `SELECT *`; specify needed columns explicitly
- Use optimistic locking (@Version) for concurrent updates when appropriate

### Caching strategy
- Cache hot data with reasonable TTL
- Use cache-aside pattern for read-heavy scenarios
- Implement cache warming for critical data
- Handle cache penetration, breakdown, and avalanche scenarios
- Invalidate cache properly on data updates

### Concurrency and thread safety
- Use distributed locks (Redis, Zookeeper) for critical sections across instances
- Design idempotent operations with deduplication tables or status machines
- Avoid thread-unsafe utilities (e.g., SimpleDateFormat; use DateTimeFormatter instead)
- Be cautious with shared mutable state
- Consider using ThreadLocal for request-scoped data

### Logging best practices
- Log key business milestones at INFO level
- Log all exceptions at ERROR level with stack traces
- Mask sensitive data (phone numbers, ID cards, passwords, tokens)
- Use structured logging with meaningful context (user ID, request ID, trace ID)
- Avoid excessive logging that impacts performance
- Use appropriate log levels (TRACE, DEBUG, INFO, WARN, ERROR)

### Performance considerations
- Use connection pooling (HikariCP) with proper configuration
- Implement batch operations instead of loops for bulk data
- Use async processing for time-consuming tasks
- Consider read-write separation for high-traffic scenarios
- Monitor and optimize slow SQL queries regularly
- Use appropriate collection types and sizes

### Security practices
- Validate all external inputs (request parameters, headers, files)
- Use parameterized queries to prevent SQL injection
- Implement proper authentication and authorization
- Apply rate limiting and request throttling for public APIs
- Record audit logs for sensitive operations
- Never expose sensitive information in logs or error messages
- Use HTTPS for all external communications

## Code review checklist

When reviewing code, check for:

### Architecture & Design
- [ ] Follows layered architecture (Controller → Service → Repository)
- [ ] Business logic is in the right layer
- [ ] No circular dependencies between modules
- [ ] Appropriate use of design patterns
- [ ] Code reusability without over-engineering

### Code Quality
- [ ] Clear and meaningful naming
- [ ] Methods are focused and reasonably sized
- [ ] Proper error handling and validation
- [ ] Adequate comments for complex logic
- [ ] No code duplication
- [ ] Follows project coding standards

### Safety & Security
- [ ] Input validation is comprehensive
- [ ] SQL injection prevention
- [ ] Proper authentication and authorization
- [ ] Sensitive data is masked in logs
- [ ] No hardcoded credentials or secrets

### Performance
- [ ] No N+1 query problems
- [ ] Appropriate use of indexes
- [ ] Efficient algorithms and data structures
- [ ] Proper use of caching
- [ ] No unnecessary database calls

### Transaction & Concurrency
- [ ] Transaction boundaries are correct
- [ ] Proper handling of concurrent access
- [ ] Idempotency for critical operations
- [ ] No potential deadlocks

### Testing
- [ ] Unit tests for business logic
- [ ] Integration tests for APIs
- [ ] Edge cases and error scenarios covered
- [ ] Tests are maintainable and readable

### Compatibility
- [ ] No breaking changes to existing APIs
- [ ] Database migrations are backward compatible
- [ ] Message format changes are versioned
- [ ] Deprecation notices for removed features

## Skill routing
If a repository skill exists for this workflow, prefer using it.
For Java backend implementation, bug fixing, code review, and test writing, prefer the java backend team skill.
