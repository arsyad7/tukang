# tukang

A fullstack developer's skill suite for [Claude Code](https://claude.com/claude-code): one toolbox for the whole lifecycle, from spec and planning through build, review, audit, docs, and shipping, with agents doing the legwork and gates where a human should decide.

Tuned for Go backend services, React + TypeScript frontends (antd + Tailwind), and payment systems, but every skill detects the actual stack first and follows the repo's own conventions.

## The ADLC flow

`/adlc <idea>` takes a product from idea to delivery. You approve at every gate (★); agents do the rest.

```
discover ─★─> prd ─★─> techspec + testcases ─★─> blueprint → build ──> qa ∥ review ─(auto gate)─> docs → ship ─★─> learn
requirements   PRD, FSD,   tech spec, test cases,   plan, code (TDD),     different model      release notes,
locked         user flows  model roster              ledger                than the builder     merge / PR / keep
```

Everything lands in `docs/adlc/<date>-<slug>/` (`00-requirements.md` … `09-release-notes.md`, `state.md`), so `/adlc resume <slug>` picks up in any session. QA and code review always run on a different model than the code was built with (default: build `sonnet`, QA + review `opus`; `codex`/`gemini` CLIs are offered as extra reviewers when installed).

## Skills

| Command | What it does |
|---|---|
| `/adlc <idea>` · `resume <slug>` · `status` | Orchestrates the whole lifecycle above with gates and resumable state |
| `/discover <idea>` | Requirements gathering: short question rounds against a checklist until you lock them |
| `/prd` | PRD + FSD (numbered FR-IDs) + user flows (mermaid) with a consistency review |
| `/techspec` | Architecture, data model, API/event contracts, sequences, security, rollout, FR traceability |
| `/testcases` | Traceable test suite (TC-IDs, priority, level, coverage matrix) that drives both TDD and QA |
| `/qa` | Executes test cases against the running system, files defects, gives a Pass/Fail/Blocked verdict |
| `/spec <change>` | Lighter single-feature spec for changes to an existing system |
| `/blueprint` | Plan: small tasks with exact files, interfaces, tests, verify commands |
| `/build` | Fresh subagent per task, test-first, review per task on a different model, ledger |
| `/tdd <behaviour>` | Red → green → refactor. No production code without a failing test first |
| `/debug <symptom\|ID>` | Root cause before any fix; stop and rethink after 3 failed fixes |
| `/verify` | Fresh evidence before any "done" claim |
| `/review [PR\|branch\|--staged\|--receive]` | Diff review with reviewers scaled to diff size: Act on / Consider / Noted / Dismissed |
| `/audit [scope] [--focus x] [--quick\|--deep]` | Parallel auditors by dimension, every finding vetted at file:line, written as a findings report |
| `/docs [readme\|api\|adr\|runbook\|changelog\|drift]` | Documentation checked against the code |
| `/ui [build\|review\|polish\|motion]` | UI/UX, accessibility, and motion rules for data-heavy apps |
| `/how <question> [--critique]` | Trace a flow across services with file:line references and a diagram |
| `/ship` | Pre-flight → commit/PR text → merge, PR, or keep |
| `/learn` | Turn session lessons into checks, CLAUDE.md rules, or skill updates |
| `stack` *(auto)* | Shared references: Go, frontend, payments checklist, verification commands |

## Install

**As a plugin** (any machine; commands are namespaced, e.g. `/tukang:audit`):

```
/plugin marketplace add arsyad7/tukang
/plugin install tukang@tukang
```

**As linked skills** (short commands like `/audit`; edits in your clone apply immediately):

```bash
git clone https://github.com/arsyad7/tukang.git
cd tukang && ./install.sh
# custom config dir: CLAUDE_CONFIG_DIR=~/.claude-custom ./install.sh
# remove:            ./install.sh --uninstall
```

Use one method per machine. Doing both gives you every skill twice.

## Evals

`evals/` holds behavioural test cases run with `claude plugin eval` (each case runs with and without the plugin so you see the delta). Fixtures include a small Go payment service with planted bugs.

```bash
claude plugin eval . --scaffold --allow-tools Bash Write Edit Agent --runs 1
```

## Layout

```
.claude-plugin/   plugin.json + marketplace.json
skills/<name>/    SKILL.md + references/ (loaded only when needed)
skills/stack/     shared conventions every other skill reads
evals/            eval cases + fixtures for `claude plugin eval`
install.sh        symlink installer
```

## Credits

Patterns adapted from [obra/superpowers](https://github.com/obra/superpowers) (iron laws, gated lifecycle, subagent-driven development), [poteto/noodle](https://github.com/poteto/noodle) and [poteto/how](https://github.com/poteto/how) (triage, reviewers scaled to diff size, vetting), [emilkowalski/skills](https://github.com/emilkowalski/skills) (motion and UI review), [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (UI priority checklist), and [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (security, ADRs).

## License

MIT, see [LICENSE](LICENSE).
