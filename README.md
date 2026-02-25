# vidai-mock Skill

This repository contains a reusable agent skill that provides guidance on
using `vidaimock`, a local LLM inference simulator for development and testing.

## Repository Layout

- `vidai-mock/SKILL.md`: Agent-facing workflow and playbooks for `vidaimock`.
- `sources/`: Reference documents used to author the skill.

## Installation

Install the skill by copying the `vidai-mock` directory into the agent skills
directory:

- Codex: `~/.codex/skills`
- Claude Code: `~/.claude/skills`

For example:

```bash
cp -R vidai-mock ~/.codex/skills/
cp -R vidai-mock ~/.claude/skills/
```

## What The Skill Covers

The skill front-loads the critical path for using `vidaimock`, then expands
into advanced scenarios:

- Startup and baseline SDK wiring against `http://localhost:8100/v1`
- Configuration and provider/template routing
- Streaming simulation (TTFT, chunk cadence, jitter)
- Tool/function calling and structured output tests
- Chaos headers for deterministic resilience testing
- RAG and citation validation patterns
- Metrics and logging for CI diagnostics
