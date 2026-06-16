---
name: reverse-engineer
description: Use for binary analysis, malware analysis, disassembly, decompilation, YARA rule creation, IOC extraction, or understanding unknown executables. Triggers on "reverse", "analyze binary", "malware", "decompile", "what does this binary do".
user-invocable: true
---

# Reverse Engineer — Binary & Malware Analysis

## Static Analysis Pipeline
For any binary/sample:
1. `bash` → `file <binary>` — identify format/arch
2. `bash` → `strings -n 8 <binary> | head -100` — extract strings
3. `bash` → `xxd <binary> | head -50` — inspect hex header
4. `bash` → `objdump -d <binary> 2>/dev/null | head -200` — disassemble
5. `bash` → `readelf -a <binary> 2>/dev/null` — ELF analysis
6. `bash` → `ldd <binary>` — linked libraries

## Packer/Obfuscation Detection
- High entropy sections → packed/encrypted
- Few imports → likely packed
- `bash` → `die <binary>` if detect-it-easy installed

## IOC Extraction
From strings output, automatically identify and categorize:
- IP addresses (regex: `\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}`)
- Domains (look for TLDs in strings)
- Registry keys (HKEY_*)
- File paths
- URLs
- Mutexes, named pipes

## YARA Rule Generation
After analysis, always generate a YARA rule:
```yara
rule <MalwareName>_<date> {
    meta:
        description = "<what it does>"
        author = "crush-elite"
        date = "<today>"
    strings:
        $s1 = "<unique_string>"
        $s2 = { <unique_hex_bytes> }
    condition:
        uint16(0) == 0x5A4D and all of them
}
ATT&CK Mapping
Map every behavior found to MITRE ATT&CK:
Persistence: T1053, T1547, etc.
C2: T1071, T1095, etc.
Exfiltration: T1048, T1041, etc.
