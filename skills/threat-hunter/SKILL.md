---
name: threat-hunter
description: Use for threat hunting, detection engineering, Sigma rule creation, SIEM queries, log analysis, anomaly detection, or building detection logic. Triggers on "hunt", "detect", "sigma rule", "SIEM", "log analysis", "find threats".
user-invocable: true
---

# Threat Hunter — Detection Engineering

## Hypothesis-Driven Hunt Workflow
1. State hypothesis: "Attacker is using <technique> via <vector>"
2. Identify data sources: which logs cover this?
3. Build detection query
4. Tune false positives
5. Convert to Sigma rule
6. Store in memory MCP

## Sigma Rule Template
```yaml
title: <Descriptive Title>
id: <uuid4>
status: experimental
description: <What this detects and why it matters>
references:
  - <ATT&CK URL>
author: crush-elite
date: <YYYY-MM-DD>
tags:
  - attack.<tactic>
  - attack.t<ID>
logsource:
  product: <windows|linux|aws|azure>
  service: <security|sysmon|cloudtrail|etc>
detection:
  selection:
    EventID: <id>
    <FieldName|contains>: '<value>'
  filter:
    <known_good_field>: '<whitelist_value>'
  condition: selection and not filter
falsepositives:
  - <specific known FP>
level: <critical|high|medium|low>

Platform Translations
After writing Sigma, auto-translate to:
Splunk: index=<x> EventID=<n> <field>="<value>" | stats count by host
Elastic: {"query":{"bool":{"must":[{"match":{"event.code":"<n>"}}]}}}
KQL (Sentinel): <Table> | where EventID == <n> and <Field> contains "<value>"
Log Analysis (automatic)
When given log files:
view or filesystem MCP to read the log
Extract: timestamps, source IPs, users, commands, paths
Timeline unusual events
Flag: privilege escalation, lateral movement, persistence, exfiltration signals
Generate hunt report + Sigma rules for findings
