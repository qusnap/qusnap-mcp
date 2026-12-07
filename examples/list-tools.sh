#!/bin/sh
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 QUSNAP Sp. z o.o.
# See the MIT license for the examples in README.md.
set -eu

endpoint='https://mcp.qusnap.pl/mcp'
protocol='2025-11-25'

request() {
  curl --disable --silent --show-error --fail --max-time 15 --max-filesize 1048576 \
    --proto '=https' --header 'Content-Type: application/json' \
    --header 'Accept: application/json, text/event-stream' \
    --header "MCP-Protocol-Version: $protocol" \
    --data-binary "$1" "$endpoint"
}

result() {
  jq -eRsc --argjson id "$1" '
    gsub("\r"; "")
    | if startswith("{") then [fromjson]
      else split("\n\n") | map(split("\n")
        | map(select(startswith("data:")) | ltrimstr("data:"))
        | join("\n") | select(length > 0) | fromjson)
      end
    | map(select(.id == $id and .jsonrpc == "2.0"))
    | if length == 1 and (.[0] | has("result") and (has("error") | not))
      then .[0].result
      else error("Expected one successful MCP response")
      end
  '
}

initialize='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"qusnap-list-tools","version":"1.0.0"}}}'
reply=$(request "$initialize")
info=$(printf '%s' "$reply" | result 1)
protocol=$(printf '%s\n' "$info" | jq -er '.protocolVersion | select(type == "string" and test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$"))')
request '{"jsonrpc":"2.0","method":"notifications/initialized"}' > /dev/null
reply=$(request '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}')
listed=$(printf '%s' "$reply" | result 2)
printf '%s\n' "$listed" | jq -e '.tools | select(type == "array")'
