# Technical sample: copy-on-write state patches

## Why this problem matters

A game UI often listens to one shared state snapshot. Sending and replacing the entire snapshot for every small change can waste bandwidth and make it difficult to tell what changed. Mutating the previous snapshot is also risky: any listener holding that snapshot may suddenly observe values it was never given.

## The sample contract

`StatePatch.apply(previous, patch)` returns a new root table.

- Every table on a changed path is cloned.
- Unchanged branches are shared with the previous snapshot.
- The previous snapshot is never written to.
- Table values supplied by a patch are copied before storage.
- Missing intermediate tables are created for a set operation.

A patch has two optional lists:

```luau
local patch = {
    set = {
        { path = { "player", "coins" }, value = 25 },
    },
    delete = {
        { path = { "session", "temporaryNotice" } },
    },
}
```

## What the sample does not include

The sample is deliberately independent of Roblox services, networking, persistence, and the private game source. A production implementation would also need message ordering, schema validation, recovery from missed updates, rate limits, telemetry, and integration tests in the actual runtime.

