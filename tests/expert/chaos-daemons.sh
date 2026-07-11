#!/bin/bash
# Test: Chaos Daemons expert content
source "$(dirname "$0")/../lib.sh"

echo "=== EXPERT: Chaos Daemons ==="

sid=$(init_session)
[ "$sid" = "__FAIL__" ] && { echo "  FAIL: init_session"; exit 1; }

# Check list_experts includes chaos-daemons
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"list_experts","arguments":{}},"id":1}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "list_experts includes chaos-daemons" "chaos-daemons.md" "$text"

# Check get_expert returns content
resp=$(call_tool "$sid" '{"jsonrpc":"2.0","method":"tools/call","params":{"name":"get_expert","arguments":{"name":"chaos-daemons.md"}},"id":2}')
json=$(echo "$resp" | cut -d'|' -f2-)
text=$(echo "$json" | parse_result)
assert_contains "get_expert returns Daemons content" "Chaos Daemons" "$text"
assert_contains "get_expert includes 4 gods" "Khorne" "$text"
assert_contains "get_expert includes god breakdown" "Tzeentch" "$text"
assert_contains "get_expert includes Nurgle" "Nurgle" "$text"
assert_contains "get_expert includes Slaanesh" "Slaanesh" "$text"

close_session "$sid"
summary
