# Vector Self-Heal Demo

End-to-end showcase proving **Vector's** core loop:

1. **Green CI:** Playwright tests pass with **0 LLM calls**.
2. **UI Drift:** Someone renames `"Continue to payment"` → `"Proceed to payment"`.
3. **Auto-Heal:** CI fails, **[`rufatazizzade/vector@v0.2.2`](https://github.com/rufatazizzade/vector)** inspects the live page via raw CDP, emits a minimal unified diff, verifies Playwright passes again, and opens a **clean Pull Request**.

## Try Locally (3 seconds)
```bash
chmod +x scripts/demo.sh scripts/simulate-drift.sh
VECTOR_BIN=vector ./scripts/demo.sh
```

## Trigger the Self-Healing PR in GitHub Actions
1. Run `./scripts/simulate-drift.sh`
2. Commit and push to `main` (or a test branch)
3. Watch **Self-Healing Playwright Demo** run, fail Playwright, invoke `rufatazizzade/vector@v0.2.2`, verify green, and open PR **`vector/auto-heal-locators`** automatically.

## Links
- Vector runtime: https://github.com/rufatazizzade/vector
- Benchmark suite: https://github.com/rufatazizzade/vector-bench
