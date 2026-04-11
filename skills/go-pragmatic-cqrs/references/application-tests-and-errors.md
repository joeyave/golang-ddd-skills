# Application Tests And Errors

## What To Test In Handlers

- correct orchestration order,
- correct calls to repositories or outbound services,
- correct mapping of command inputs into domain calls,
- correct reaction to domain or adapter errors.

## What Not To Test There

- domain edge cases that are already covered in domain tests,
- private repository behavior,
- transport serialization details.

## Mocking Style

- Prefer tiny handwritten mocks over heavy mocking frameworks.
- If a handler needs too many stubbed methods, the interface is too wide.
- Separate handlers often make tests smaller immediately.

## Error Boundaries

- Keep app-layer errors transport-agnostic.
- Translate errors into HTTP codes or gRPC status at the port boundary.
- Stable slugs or typed errors help when the same use case is exposed via multiple ports.

## POST And Created Resources

If a command creates an entity and the client wants it back:

- prefer `204 No Content` with `content-location` when practical, or
- run an explicit query after the command succeeds.

Providing the entity UUID inside the command keeps this workable even if command execution later becomes asynchronous.
