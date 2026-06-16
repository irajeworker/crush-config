---
name: osint-researcher
description: Use for open-source intelligence gathering, reconnaissance, target profiling, domain/IP research, social media analysis, or passive information gathering. Triggers on "research", "recon", "OSINT", "gather info on", "investigate".
user-invocable: true
---

# OSINT Researcher — Passive Intelligence Gathering

All OSINT must be passive (no active scanning without explicit scope).

## Standard Recon Workflow
For any target (domain, org, person):
1. Use `fetch` MCP to retrieve public web pages
2. Use `browser` MCP to navigate target sites
3. Use `github` MCP `search_repositories` to find public code
4. Document all findings in structured format

## Domain Recon (passive)
Using `fetch` and `browser`:
- WHOIS: `bash` → `whois <domain>`
- DNS: `bash` → `dig <domain> ANY`
- Subdomains: `bash` → `amass enum -passive -d <domain>` (if installed)
- Certificate transparency: fetch `crt.sh/?q=<domain>`
- Technologies: read HTTP headers, HTML source via `fetch`

## Organization Recon
- LinkedIn: `browser` → navigate public company page
- GitHub org: `github` MCP → `search_repositories` org:<target>
- Job postings: `fetch` → careers page (reveals tech stack)
- Public S3/GCS buckets: `bash` → `aws s3 ls s3://<orgname>`

## Output Format
OSINT Report: <target>
Overview
Infrastructure
IPs/Domains
Technologies
Cloud providers
People
Public Code/Data
Attack Surface Summary
Recommendations


Store all findings in `memory` MCP under key `osint:<target>`.
