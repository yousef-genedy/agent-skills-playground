# Spring Boot review checklist

Use only the sections that match the changed layers.

## Controllers / API
- Request validation (`@Valid`, constraints) present on new or changed inputs.
- Status codes and error bodies consistent with existing endpoints.
- Backward compatibility: no removed or renamed fields, changed types or new required params on a public API without versioning.
- No entity classes exposed directly; DTOs used at the boundary.
- No sensitive data (tokens, PII) in logs or responses.

## Services / transactions
- `@Transactional` placed on the service layer, with correct propagation and read-only flags.
- No self-invocation of a `@Transactional` / `@Async` / `@Cacheable` method (proxy is bypassed).
- Checked exceptions: `@Transactional` rolls back only on unchecked exceptions by default.
- No remote calls (HTTP, queue publish) inside a long database transaction without a reason.
- Idempotency for retried operations and message consumers.

## Persistence
- N+1 queries (lazy associations accessed in loops); missing fetch joins or batch size.
- New queries have supporting indexes; migrations are backward compatible with the previous app version (expand, then contract).
- No unbounded `findAll()` or missing pagination on growing tables.
- Optimistic locking or unique constraints where concurrent writes are possible.

## Concurrency and async
- Shared mutable state in singleton beans is thread safe.
- Thread pools are bounded and named; blocking calls are not made on event-loop threads.
- Timeouts, retries and circuit breakers on outbound calls; retries do not multiply load.

## Messaging / streams
- Consumer is idempotent; poison messages are handled (DLQ, ack strategy).
- Ordering and partitioning assumptions are explicit.

## Configuration and security
- No secrets in code or committed config; new properties have safe defaults.
- New endpoints are covered by the security config (authn and authz).
- Input used in queries or file paths is parameterised or sanitised.

## Observability
- Errors are logged once with context, not swallowed and not logged at every layer.
- Metrics, traces and correlation IDs propagate through new async or outbound paths.

## Tests
- New behaviour has a test that fails without the change.
- Edge cases: null or empty input, boundary values, failure of a dependency.
- Integration tests use real infrastructure (Testcontainers) where mocks would hide the bug.
