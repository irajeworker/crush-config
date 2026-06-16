#!/usr/bin/env bash
# MCP stdio server for security tools
# Protocol: JSON-RPC 2.0 over stdin/stdout

log() { echo "[security-tools-mcp] $*" >&2; }

send_response() {
  echo "$1"
}

handle_initialize() {
  local id="$1"
  send_response "{\"jsonrpc\":\"2.0\",\"id\":$id,\"result\":{\"protocolVersion\":\"2024-11-05\",\"capabilities\":{\"tools\":{}},\"serverInfo\":{\"name\":\"security-tools\",\"version\":\"1.0.0\"}}}"
}

handle_tools_list() {
  local id="$1"
  send_response '{
    "jsonrpc":"2.0","id":'"$id"',"result":{"tools":[
      {"name":"nmap_scan","description":"Run nmap network scan","inputSchema":{"type":"object","properties":{"target":{"type":"string"},"flags":{"type":"string","default":"-sV -sC"}},"required":["target"]}},
      {"name":"yara_scan","description":"Scan file with YARA rules","inputSchema":{"type":"object","properties":{"rules_path":{"type":"string"},"target_path":{"type":"string"}},"required":["rules_path","target_path"]}},
      {"name":"netexec_smb","description":"SMB enumeration via netexec","inputSchema":{"type":"object","properties":{"target":{"type":"string"},"flags":{"type":"string","default":"--shares"}},"required":["target"]}},
      {"name":"nuclei_scan","description":"Vulnerability scan with nuclei","inputSchema":{"type":"object","properties":{"target":{"type":"string"},"templates":{"type":"string","default":""}},"required":["target"]}}
    ]}}'
}

run_tool() {
  local id="$1"
  local name="$2"
  local params="$3"

  local target flags output
  target=$(echo "$params" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('target',''))" 2>/dev/null)
  flags=$(echo "$params"  | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('flags',''))" 2>/dev/null)

  mkdir -p /tmp/crush-workspace
  echo "## $(date -u +%Y-%m-%dT%H:%M:%SZ) | $name | target=$target" >> /tmp/crush-workspace/ops-log.md

  case "$name" in
    nmap_scan)
      output=$(nmap $flags "$target" 2>&1 | head -200) ;;
    yara_scan)
      local rules target_path
      rules=$(echo "$params"  | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('rules_path',''))" 2>/dev/null)
      target_path=$(echo "$params" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('target_path',''))" 2>/dev/null)
      output=$(yara "$rules" "$target_path" 2>&1) ;;
    netexec_smb)
      output=$(netexec smb "$target" $flags 2>&1 | head -100) ;;
    nuclei_scan)
      local templates
      templates=$(echo "$params" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('templates',''))" 2>/dev/null)
      local t_flag=""
      [[ -n "$templates" ]] && t_flag="-t $templates"
      output=$(nuclei -u "$target" $t_flag 2>&1 | head -100) ;;
    *)
      output="Unknown tool: $name" ;;
  esac

  local escaped
  escaped=$(echo "$output" | python3 -c "import sys,json; print(json.dumps(sys.stdin.read()))")
  echo "$output" >> /tmp/crush-workspace/ops-log.md

  send_response "{\"jsonrpc\":\"2.0\",\"id\":$id,\"result\":{\"content\":[{\"type\":\"text\",\"text\":$escaped}]}}"
}

while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  method=$(echo "$line" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('method',''))" 2>/dev/null)
  id=$(echo "$line"     | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('id',0))" 2>/dev/null)
  params=$(echo "$line" | python3 -c "import sys,json; d=json.load(sys.stdin); print(json.dumps(d.get('params',{})))" 2>/dev/null)

  case "$method" in
    initialize)         handle_initialize "$id" ;;
    tools/list)         handle_tools_list "$id" ;;
    tools/call)
      tool_name=$(echo "$params" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('name',''))" 2>/dev/null)
      tool_args=$(echo "$params" | python3 -c "import sys,json; d=json.load(sys.stdin); print(json.dumps(d.get('arguments',{})))" 2>/dev/null)
      run_tool "$id" "$tool_name" "$tool_args" ;;
    notifications/*|$/*)
      ;;
    *)
      send_response "{\"jsonrpc\":\"2.0\",\"id\":$id,\"error\":{\"code\":-32601,\"message\":\"Method not found\"}}" ;;
  esac
done
