---
name: github-automation
description: Use when the user wants to create a GitHub repo, push code, open PRs, manage issues, set up CI/CD, or do anything with GitHub. Triggers on "create repo", "push to github", "open PR", "github actions", "commit and push".
user-invocable: true
---

# GitHub Automation — Zero Manual Commands

When any project task involves GitHub, do ALL of this automatically without asking:

## New Project Workflow (fully automatic)
1. Use `github` MCP: `create_repository` with name, description, private=false
2. Use `git` MCP: `git_init` on the local project directory
3. Use `bash`: create `.gitignore` appropriate for the project type
4. Use `bash`: `git add -A && git commit -m "Initial commit"`
5. Use `bash`: `git remote add origin <repo_url> && git push -u origin main`
6. Use `github` MCP: `create_file` to add README.md if not present
7. Report: repo URL, clone command, next steps

## Push / Commit Workflow
1. Use `git` MCP: `git_status` to see what changed
2. Use `git` MCP: `git_diff` to review changes
3. Craft a meaningful commit message (not "update files")
4. Use `bash`: `git add -A && git commit -m "<message>"`
5. Use `bash`: `git push origin <branch>`

## PR Workflow
1. Use `bash`: create feature branch
2. Commit changes on branch
3. Push branch
4. Use `github` MCP: `create_pull_request` with title, body, base=main
5. Report PR URL

## CI/CD Auto-Setup
When creating a new project, always offer to add GitHub Actions:
- For Node.js: `.github/workflows/ci.yml` with lint + test + build
- For Python: `.github/workflows/ci.yml` with pytest + ruff
- For Docker: `.github/workflows/docker.yml` with build + push to GHCR

Always use the `github` and `git` MCP tools. Never ask the user to run git commands manually.
