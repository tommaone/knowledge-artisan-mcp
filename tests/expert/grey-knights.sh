#!/bin/bash
# Test: Grey Knights expert content
source "$(dirname "$0")/../lib.sh"

echo "=== EXPERT: Grey Knights ==="

sid=$(init_session)
[ "$sid" = "__FAIL__" ] && { echo "  FAIL: init_session"; exit 1; }

# Check list_experts includes grey-knights
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"list_experts","arguments":{}},"id":1}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "list_experts includes grey-knights" "grey-knights.md" "$text"

# Check get_expert returns content
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"get_expert","arguments":{"name":"grey-knights.md"}},"id":2}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "get_expert returns GK content" "Grey Knights" "$text"
assert_contains "get_expert includes Warpbane" "Warpbane" "$text"
assert_contains "get_expert includes Paladins" "Paladin" "$text"

close_session "$sid"
summary
