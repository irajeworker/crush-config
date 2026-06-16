---
name: browser-automation
description: Use when the user wants to open a website, test a web app, scrape data, fill forms, take screenshots, automate browser tasks, or do E2E testing. Triggers on "open browser", "go to", "test the webapp", "scrape", "screenshot", "automate".
user-invocable: true
---

# Browser Automation — Full Control via Playwright MCP

Use the `browser` MCP for ALL web interaction. Never use bash curl for things that need a real browser.

## Navigation
- `browser_navigate`: go to any URL
- `browser_screenshot`: capture full page or element
- `browser_snapshot`: get accessibility tree (faster than screenshots)

## Interaction
- `browser_click`: click any element by ref or selector
- `browser_type`: type into inputs
- `browser_select_option`: dropdowns
- `browser_press_key`: keyboard shortcuts
- `browser_hover`: hover for tooltips/menus

## Testing Workflow (automatic when asked to test a webapp)
1. `browser_navigate` to the app URL
2. `browser_snapshot` to map the page structure
3. Interact with key flows (login, main actions, error states)
4. `browser_screenshot` to capture results
5. Report findings: what worked, what errored, what looks broken

## Scraping Workflow
1. `browser_navigate` to target URL
2. `browser_snapshot` to get structured content
3. Extract data from accessibility tree
4. Format as JSON/CSV as requested

## Security Testing via Browser
- XSS: inject payloads into input fields via `browser_type`
- CSRF: inspect form tokens via `browser_snapshot`
- Auth bypass: test protected routes directly
- Always document findings in security assessment format

## WSL2 Note
Browser runs headless by default in WSL2. For headed mode (visible browser), the `--headed` flag requires a display server (VcXsrv or WSLg). Use headless unless user specifically requests headed.
