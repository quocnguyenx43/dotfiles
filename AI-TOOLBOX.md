# AI Toolbox

A catalog of AI / coding-agent ecosystem tools — both what I use and what is
"nice to know" / worth exploring. This is a reference for discovery; for the
stack I actually run day-to-day, see [`README.new.md`](./README.new.md).

Legend:
- ✅ **using** — currently part of my setup
- 👀 **worth knowing** — explored or on the radar, not actively used

## Table of Contents

- [Coding Agents & IDEs](#coding-agents--ides)
- [AI & Coding Agents (CLI / Web)](#ai--coding-agents-cli--web)
- [LLM Runtimes](#llm-runtimes)
- [Token & Usage Monitors](#token--usage-monitors)
- [Agent Tooling & Memory](#agent-tooling--memory)
- [Orchestrators](#orchestrators)
- [Proxies & Gateways](#proxies--gateways)
- [Token Optimization](#token-optimization)
- [MCP Servers](#mcp-servers)
- [Skills](#skills)
- [Plugins](#plugins)
- [Spec & Planning](#spec--planning)
- [Knowledge Graph & Codebase Understanding](#knowledge-graph--codebase-understanding)
- [Agent Frameworks](#agent-frameworks)
- [SaaS AI](#saas-ai)
- [Dependent Tools](#dependent-tools)

---

## Coding Agents & IDEs

Editors and IDEs that ship (or integrate) coding agents.

- ✅ [Antigravity](https://www.antigravity.google/) — Antigravity coding agent
- ✅ [Cursor](https://www.cursor.so/) — Cursor coding agent
- ✅ [Visual Studio Code](https://code.visualstudio.com/)
- ✅ [Xcode](https://developer.apple.com/xcode/) — macOS-only
- ✅ [PyCharm](https://www.jetbrains.com/pycharm/)
- ✅ [Neovim](https://neovim.io/)
- 👀 OpenCode
- 👀 [Zed](https://zed.dev/)
- 👀 [Windsurf](https://windsurf.com/)
- 👀 [GitHub Copilot](https://github.com/features/copilot)
- 👀 [Aider](https://aider.chat/)
- 👀 [Cline](https://cline.bot/)
- 👀 [Roo Code](https://roocode.com/)
- 👀 [Devin](https://devin.ai/)
- 👀 [Lovable](https://lovable.dev/)

## AI & Coding Agents (CLI / Web)

- ✅ [Claude](https://www.anthropic.com/products/claude) — `claude-code` CLI + web/desktop
- ✅ [OpenAI Codex](https://platform.openai.com/docs/guides/code) — CLI coding agent
- ✅ [Gemini CLI](https://ai.google.dev/) — CLI coding agent
- 👀 [Qwen Code](https://qwen.ai/qwencode)
- 👀 [Jules](https://jules.ai/) — web-based + CLI coding agent
- 👀 Antigravity CLI

## LLM Runtimes

Run models locally / self-hosted.

- 👀 [Ollama](https://ollama.com/)
- 👀 [llama.cpp](https://github.com/ggerganov/llama.cpp)
- 👀 [LM Studio](https://lmstudio.ai/)
- 👀 `vllm` (install as a tool)
- 👀 `huggingface-cli` (install as a tool)

## Token & Usage Monitors

Track token usage / cost of coding agents.

- 👀 ClaudeBar (macOS)
- 👀 CodexBar
- 👀 meterbar
- 👀 [agentpet](https://github.com/ntd4996/agentpet)

## Agent Tooling & Memory

Skill marketplaces, agent managers, and shared memory layers.

- 👀 [Antigravity Manager](https://github.com/lbjlaq/Antigravity-Manager)
- 👀 [skills.sh](https://skills.sh)
- 👀 [Antigravity Awesome Skills](https://github.com/sickn33/antigravity-awesome-skills)
- **Unified memory layer for multiple coding agents**
    - 👀 [cipher](https://github.com/campfirein/cipher)
    - 👀 Mem0
    - ✅ `claude-mem` — works across Codex, Claude Code, Cursor, OpenCode
- 👀 `dsclca12/auto_reg`
- 👀 `asz798838958/aBaiAutoplus`

## Orchestrators

Coordinate multiple agents / tasks.

### Managers
- 👀 superset.sh
- 👀 vibe-kanban
- 👀 Conductor
- 👀 cmux

### Coordinators
- 👀 ClaudeFlow (Ruflo)

## Proxies & Gateways

Route / proxy LLM API traffic.

- 👀 CLIProxyAPI
- 👀 9Router
- 👀 rtk
- 👀 [LiteLLM](https://github.com/BerriAI/litellm)
- 👀 [OpenRouter](https://openrouter.ai/)
- 👀 freellmapi
- 👀 free-claude-code

## Token Optimization

Reduce token consumption.

- 👀 caveman

## MCP Servers

Model Context Protocol servers (remote).

- ✅ Context7
- ✅ GitHub
- ✅ Playwright
- ✅ Notion
- 👀 HuggingFace
- 👀 Memory / Search
- 👀 Filesystem
- 👀 Docker

## Skills

Reusable agent skills.

- ✅ `anthropic/feature-dev`
- ✅ `anthropic/memory-bank`
- ✅ `anthropic/frontend-design`

## Plugins

- ✅ `claude-plugins-official/superpowers`
- ✅ `addyosmani/agent-skills`
    - Skills: `context-engineering/`, `debugging/`, `api-and-interface-design/`
- ✅ `everything-claude-code` — great for building agents (Evaluation Driven Development)
    - Rules: common, python, typescript
    - Skills:
        - `eval-harness/`, `autonomous-loops/`, `iterative-retrieval/`, `continuous-learning-v2/`
        - `cost-aware-llm-pipeline/`, `regex-vs-llm-structured-text/`
        - Coding (deterministic): `frontend-patterns/`, `backend-patterns/`, `database-migrations/`, `deployment-patterns/`
- 👀 `mvanhorn/last30days-skill` — nice for news reports

## Spec & Planning

- 👀 [github/spec-kit](https://github.com/github/spec-kit)
- 👀 OpenSpec
- 👀 CLI-Anything

## Knowledge Graph & Codebase Understanding

- 👀 `uv tool install code-review-graph`
- ✅ `claude-mem`
- [CodeWiki](https://github.com/quocnguyenx43/CodeWiki) — explore internal/public codebases
- [DeepWiki](https://github.com/quocnguyenx43/deepwiki) — explore internal/public codebases
- [Sourcegraph](https://sourcegraph.com/) — code search

## Agent Frameworks

- 👀 DeerFlow
- 👀 Harness

## SaaS AI

- 👀 Viktor AI
- 👀 Manus AI

## Dependent Tools

Tools other agents/workflows depend on.

- ✅ `gh` — used by `claude --autofix-pr`
