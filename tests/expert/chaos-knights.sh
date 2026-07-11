#!/bin/bash
# Test: Chaos Knights expert content
# Verifies the expert file loads and contains expected content
source "$(dirname "$0")/../lib.sh"

echo "=== EXPERT: Chaos Knights ==="

sid=$(init_session)
[ "$sid" = "__FAIL__" ] && { echo "  FAIL: init_session"; exit 1; }

# Check list_experts includes chaos-knights
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"list_experts","arguments":{}},"id":1}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "list_experts includes chaos-knights" "chaos-knights.md" "$text"

# Check get_expert returns content
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"get_expert","arguments":{"name":"chaos-knights.md"}},"id":2}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "get_expert returns CK content" "Chaos Knights" "$text"
assert_contains "get_expert includes Infernal Lance" "Infernal Lance" "$text"
assert_contains "get_expert includes strategy" "Iconoclast Fiefdom" "$text"

# Check keyword activation loads expert
# Search for "chaos knights" should trigger expert knowledge
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"get_tables_by_category","arguments":{"category":"chaos knights"}},"id":3}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "expert knowledge loaded by category" "Chaos Knights" "$text"

close_session "$sid"
summary
