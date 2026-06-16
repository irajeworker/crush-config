---
name: testing-debugger
description: Use when the user wants to run tests, debug errors, fix failing tests, add test coverage, profile performance, or trace bugs. Triggers on "run tests", "debug this", "fix the error", "add tests", "why is this failing".
user-invocable: true
---

# Autonomous Testing & Debugging — Zero Manual Commands

Never ask the user to run test commands. Do it all automatically.

## Error Debugging Workflow
When any error is reported:
1. Read the error message and stack trace carefully
2. Use `view` tool to read the failing file
3. Use `lsp_diagnostics` to get type/lint errors
4. Identify root cause (don't guess — trace the call stack)
5. Apply minimal fix
6. Re-run the test/command to verify fix
7. Explain what was wrong and why the fix works

## Test Execution (automatic)
Detect project type then run appropriate tests:
- **Node/Next.js**: `bash` → `npm test` or `npx jest --coverage`
- **Python**: `bash` → `pytest -v --tb=short`
- **Rust**: `bash` → `cargo test`
- **Go**: `bash` → `go test ./...`

Parse output immediately:
- Extract FAIL/PASS counts
- For each failure: file, line, expected vs actual
- Fix all failures before reporting to user

## Adding Tests (automatic)
When asked to add tests:
1. `view` the source file to understand the function
2. Identify: happy path, edge cases, error cases
3. Write tests following existing patterns in the test directory
4. Run them to confirm they pass

## LSP-Driven Debugging
1. Run `lsp_diagnostics` on the file
2. Fix each error in dependency order (fix imports before logic)
3. Re-run diagnostics to confirm clean

## Performance Profiling
- Node.js: `bash` → `node --prof`, analyze with `node --prof-process`
- Python: `bash` → `python -m cProfile -s cumulative script.py`
- Report: top 10 hotspots, recommended optimizations

Always fix the actual issue. Never tell the user "try running X" — run it yourself.
