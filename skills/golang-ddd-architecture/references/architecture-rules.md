# Architecture Rules

## Layer Matrix

| Layer | Purpose | Can import | Must not import |
| --- | --- | --- | --- |
| `domain` | business rules, invariants, behavior | standard library, local domain packages | transport, protobuf, SQL, Firestore, HTTP clients, Terraform, Cloud SDKs |
| `app` | orchestration and use cases | `domain`, consumer-owned interfaces | concrete adapters, HTTP handlers, gRPC servers |
| `ports` | inbound transport | `app`, `domain` DTO mapping helpers | concrete adapter internals |
| `adapters` | outbound integrations | `app`, `domain` | inbound transport packages |

## Go-Specific Rules

- Define interfaces where they are consumed, not where they are implemented.
- Keep interfaces small enough that handwritten mocks stay trivial.
- Use `main` or a dedicated wiring package as the composition root.
- Treat import cycles as a design signal. Move the interface inward or split the use case instead of collapsing packages.

## Model Boundaries

- Separate DB models from HTTP or gRPC response models when they change for different reasons.
- Separate domain types from persistence models when storage concerns start shaping the behavior model.
- Duplicate data shapes if it removes coupling between layers.
- Prefer mapping code over one shared struct with many tags and special-case mutations.

## Value Boundaries

Separate structs are not enough: values leak too. A domain with no tags and no transport imports can still own the wire format through its enum values and through codes copied from external systems.

- Domain enum values are internal. Do not let `type Kind string` constants double as API strings: `Kind: string(op.Kind)` in a port makes every domain rename a silent contract change.
- Translate enums in both directions at the boundary: an explicit `switch` or map in `ports` for clients, in `adapters` for external systems. Unknown values are errors, not empty strings.
- Parse inbound strings in the port. `ParseX(s)` that only casts the client string to a domain type moves the client contract into the domain.
- Adapters translate external schemas into domain concepts. Response tag names, status codes like `"A"`, numeric attribute or template IDs, and external date layouts stay in the adapter; the domain receives named fields, `bool`s, typed values, and `time.Time`.
- Domain field names follow the business, not the JSON or XML: `Principal`, `Interest`, `Balance` in the domain, `rest`, `percent`, `summ` only in port or adapter tags.
- Cover each translation table with a test that iterates every domain value, so a new enum value cannot ship unmapped.

```go
// domain
type Kind int

const (
	KindCreditPay Kind = iota + 1
	KindDeposit
)

// ports
var kindWire = map[domain.Kind]string{
	domain.KindCreditPay: "credit_pay",
	domain.KindDeposit:   "deposit",
}
```

Check: does renaming a domain constant or field change a JSON response or a request to an external service? If yes, the boundary leaks.

Keep it proportional: business codes that the business itself speaks (product or technology codes used in requirements) can live in the domain. Protocol details of a particular API cannot.

## Package Layouts That Fit This Style

Small service:

```text
internal/trainings/
  ports/http/
  app/
  domain/training/
  adapters/
```

Service with pragmatic CQRS:

```text
internal/trainings/
  ports/http/
  ports/grpc/
  app/command/
  app/query/
  domain/training/
  adapters/
```

## Anti-Patterns

- HTTP or gRPC handlers directly mixing database reads, authorization, and business rules.
- One `service` type with many unrelated methods and a wide dependency interface.
- Reusing the same struct for Firestore, JSON responses, and domain behavior.
- Domain packages importing protobuf, SQL drivers, Firestore clients, or HTTP clients.
- Domain string constants returned to clients as-is, or domain constants that spell an external API's tag names, status codes, or attribute IDs.
- Moving everything into one package just to avoid import cycles.
- Treating microservices as the fix for bad boundaries inside a service.

## Keep The Design Smaller When

- The service is simple CRUD over one data shape.
- The business language is not richer than create, update, delete, and list.
- Most complexity sits in infrastructure plumbing rather than domain behavior.
- A heavier split would only add ceremony without improving testability or change isolation.

## Example Project

- Practical example repo used across the book: [ThreeDotsLabs/wild-workouts-go-ddd-example](https://github.com/ThreeDotsLabs/wild-workouts-go-ddd-example)
