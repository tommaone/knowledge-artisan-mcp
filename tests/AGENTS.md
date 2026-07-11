# tests/ — MCP Server Test Suite

This directory contains all tests for the turtleatlas-mcp server.

## Structure

| File | What it tests |
|------|---------------|
| `t01_basics.sh` | Health endpoint, server reachability |
| `t02_session.sh` | Session lifecycle (create, reuse, delete) |
| `t03_tools.sh` | All 10 tools respond correctly |
| `t10_multi_step.sh` | Multi-step workflow across tools |
| `t20_concurrency.sh` | 10 parallel agents |
| `t30_errors.sh` | Edge cases, malformed requests, missing params |
| `t40_integrity.sh` | Data integrity, session isolation |
| `t50_cleanup.sh` | Session cleanup, memory leak check |
| `expert/*.sh` | Per-expert content verification tests |

## Running Tests

```bash
# Prerequisite: server running on port 3456
node index.js --port=3456

# Run all tests
bash tests/run.sh

# Run specific tests
bash tests/run.sh t01 t02
bash tests/run.sh expert/chaos-knights

# Custom server URL
SERVER=http://other:3456/mcp bash tests/run.sh
```

## Test Library

`lib.sh` provides:
- `init_session` — create MCP session, return session ID
- `call_tool <sid> <json-rpc-body>` — call any tool, return `HTTP_CODE|JSON`
- `parse_result` / `parse_error` — extract content from JSON-RPC response
- `assert_eq`, `assert_contains`, `assert_true`, `assert_status` — assertions
- `summary` — print pass/fail tally

## Adding a New Test

1. Create `tNN_name.sh` (infrastructure) or `expert/<name>.sh` (content)
2. Source `lib.sh` at the top
3. Use `assert_*` functions
4. End with `summary`
5. `run.sh` discovers it automatically (t*.sh pattern + expert/*.sh)
