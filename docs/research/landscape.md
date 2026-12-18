# Landscape: repo-auditor

- Date: 2026-12-18
- Based on: `docs/why.md`, `docs/what.md`, `docs/how.md`

## Decision for v1

Build the audit as a stack of **deterministic scanners first, one read-only Claude review last**. The skills and instruction-file scanners are young and unmeasured, so v1 must also include a small test set of booby-trapped repos to compare them.

| Order | Tool or approach | Serves (what.md) | Why |
| --- | --- | --- | --- |
| 1 | Clone without executing, pin SHA (already in how.md) | Never execute target code | Prerequisite for everything else |
| 2 | [Betterleaks](https://github.com/betterleaks/betterleaks) (fallback: Gitleaks) | Secrets and sensitive files | Drop-in successor of Gitleaks, MIT, scans filesystem and history |
| 3 | [Skill Doctor](https://github.com/KalarisLabs/Skill-Doctor) + [SkillSpector](https://github.com/NVIDIA/SkillSpector) `--no-llm` | Injection in skills and instruction files | Offline, SARIF output, Apache-2.0; run both on fixtures and keep the better one |
| 4 | [Opengrep](https://github.com/opengrep/opengrep) with our own small rules | Install hooks, `curl \| sh`, obfuscation, network | Open-source engine, rules are ours to write (no ready ruleset for this) |
| 5 | [OSV-Scanner](https://github.com/google/osv-scanner) | Dependencies with known vulnerabilities | Maintained by Google, recursive directory scan |
| 6 | Claude, read-only (`claude-code-action`) | Intent and context the rules miss | Subscription token is officially supported; verdict never rests on it alone |
| Later | zizmor, GuardDog, Scorecard | CI workflows, malicious dependencies, repo hygiene | Useful signals, not needed for the first prototype |

Dropped for v1: TruffleHog, Semgrep CE, Snyk Agent Scan, `claude-code-security-review`.

## Research questions

| # | Category or question | Source |
| --- | --- | --- |
| 1 | Secrets and sensitive files | what.md: scope, secrets |
| 2 | Hidden execution, install scripts, obfuscation, network access | what.md: scope, install scripts and code |
| 3 | Prompt injection in skills and instruction files | what.md: scope, skills |
| 4 | Dependencies: known vulnerabilities, suspicious names | what.md: scope, dependencies |
| 5 | Risky CI workflows in the target | what.md: scope, workflows |
| 6 | Does the Claude action work with a subscription token and read-only tools? | how.md: authentication, open questions |
| 7 | How to get a structured verdict out of the Claude step? | how.md: open questions |
| 8 | Do similar projects exist? | why.md: alternatives |

## Categories

### 1. Secrets and sensitive files

Need: find credentials in files and git history, fast, without contacting the issuing services.

| Tool | What it does | Fit for us | Maintenance | License | Verdict |
| --- | --- | --- | --- | --- | --- |
| [Betterleaks](https://github.com/betterleaks/betterleaks) | Secrets scanner by Gitleaks' original author; reads Gitleaks configs | Scans a path or git history; drop-in for Gitleaks flags ([Help Net Security](https://www.helpnetsecurity.com/2026/03/19/betterleaks-open-source-secrets-scanner/)) | Launched 2026, 367 commits, maintained by the Gitleaks team; no release date visible on the page | MIT | use: same features, healthier governance |
| [Gitleaks](https://github.com/gitleaks/gitleaks) | The established regex-based scanner | Same job; ubiquitous in CI | Latest release v8.30.1 on 2026-03-21 (page copy of 2026-11-09); its author says he lost full control of the repo ([The New Stack](https://thenewstack.io/betterleaks-open-source-secret-scanner/)) | Not stated on the page | maybe: fallback if Betterleaks misbehaves |
| [TruffleHog](https://github.com/trufflesecurity/trufflehog) | Detects and verifies secrets against live services | Verification would call third-party APIs with found keys; we do not need it | Not checked | unverified | skip: unneeded risk |

Gap: none for v1.

### 2. Dangerous code patterns, install hooks, obfuscation

Need: flag command execution, downloads piped to a shell, encoded payloads, unexpected network calls.

| Tool | What it does | Fit for us | Maintenance | License | Verdict |
| --- | --- | --- | --- | --- | --- |
| [Opengrep](https://github.com/opengrep/opengrep) | Open fork of the Semgrep engine; reads Semgrep rules, outputs SARIF and JSON | Pattern engine we can feed our own rules; 30+ languages ([AppSec Santa](https://appsecsanta.com/opengrep)) | v1.31.0 on 2026-10-15 ([Codacy](https://blog.codacy.com/opengrep-vs-semgrep)); 10,840 commits | LGPL-2.1 | use: engine for custom rules |
| [Semgrep CE](https://github.com/semgrep/semgrep) | Original engine and community rules | Its rules are under a restricted license since Semgrep's license change ([InfoQ](https://www.infoq.com/news/2025/02/semgrep-forked-opengrep)) | Not checked | unverified | skip: licensing friction, Opengrep covers it |

Gap: no ready ruleset targets "audit an untrusted repo before use". We write a small rule set: install and build hooks (`postinstall`, `setup.py`, Makefile), `curl | sh`, base64 or hex payloads executed, outbound calls to raw IP addresses. The checklist in [agent-supply-chain-audit](https://github.com/Felixwang007/agent-supply-chain-audit) (five static checks) is a starting point.

### 3. Prompt injection in skills and instruction files

Need: detect hostile instructions in `SKILL.md`, `AGENTS.md`, `CLAUDE.md`, rules files and MCP manifests, including hidden text.

| Tool | What it does | Fit for us | Maintenance | License | Verdict |
| --- | --- | --- | --- | --- | --- |
| [Skill Doctor](https://github.com/KalarisLabs/Skill-Doctor) | Offline scanner, eleven threat classes, hidden-Unicode checks | Covers `SKILL.md`, `AGENTS.md`, rules files, MCP manifests; SARIF output and fail-on exit codes ([Kalaris Labs](https://kalarislabs.com/research/skill-doctor)) | v0.1.0 published 2026-09-28, 70 commits, 16 stars; author states accuracy is not yet measured | Apache-2.0 | use: trial on fixtures |
| [SkillSpector](https://github.com/NVIDIA/SkillSpector) | NVIDIA scanner: patterns, taint flows, YARA, optional LLM pass | Static pass with `--no-llm`; JSON and SARIF; pip install; queries OSV.dev for CVEs ([Help Net Security](https://www.helpnetsecurity.com/2026/08/03/skillspector-open-source-agent-skill-security-scanner/)) | 3,132 commits; release date not visible on the page | Apache-2.0 | use: trial on fixtures, keep LLM pass off |
| [Snyk Agent Scan](https://github.com/snyk/agent-scan) | Scans skills and MCP servers via the Snyk analysis API | Needs `SNYK_TOKEN`; skill content is sent to Snyk; has `--ci` | Page copy of 2026-10-27; CLI line v0.6+ uses a new API | Apache-2.0 | maybe: adds a vendor dependency |
| [skill-vet](https://github.com/ruslanlap/skill-vet) | Zero-dependency static scanner, pre-commit hook | Small and simple; v0.2.0 | Young project, unchecked | unverified | maybe: read the rules for ideas |
| [skscan](https://skvault.dev/) | `npx` scanner for `SKILL.md` | v0.1.0, fewer details | Young project, unchecked | MIT | skip: overlaps with the two above |

Gap: no benchmark compares these tools, and all are recent. We cannot know their false-positive rate without our own fixtures. Skill Doctor lists "scanner hijacking" as a threat class: injection aimed at the scanner itself, which also applies to our Claude step.

### 4. Dependencies and supply chain

Need: known vulnerabilities and suspicious package names among declared dependencies.

| Tool | What it does | Fit for us | Maintenance | License | Verdict |
| --- | --- | --- | --- | --- | --- |
| [OSV-Scanner](https://github.com/google/osv-scanner) | Finds vulnerable dependencies from lockfiles and manifests | `osv-scanner scan source -r <dir>`; many ecosystems ([docs](https://google.github.io/osv-scanner/usage/)) | v2.7.1 on 9 Nov (year not shown; page copy of 2026-12-16) | unverified (Apache-2.0 expected) | use: covers the "known vulnerabilities" scope item from manifests and lockfiles, without installing anything |
| [GuardDog](https://github.com/DataDog/guarddog) | Heuristics for malicious PyPI, npm, Go, RubyGems packages and some GitHub Actions | Can verify a lockfile; typosquatting and metadata checks; 3.0 article dated 2026-06-26 ([Datadog](https://securitylabs.datadoghq.com/articles/guarddog-3-0-release/)) | Active; maintainers report past flaws where a crafted package could read or write files, so run it isolated | unverified | maybe: add after the first prototype |
| [OpenSSF Scorecard](https://scorecard.dev/) | 18 checks on a repo's security practices | Measures practices, not code quality ([NHI Mgmt Group](https://nhimg.org/openssf-scorecard-guide)); cheap extra signal | Not checked | unverified | maybe: later, as a hint only |

Gap: scanners themselves read untrusted input, so they run in the no-secret job with pinned versions.

### 5. Risky workflows in the target

| Tool | What it does | Fit for us | Maintenance | License | Verdict |
| --- | --- | --- | --- | --- | --- |
| [zizmor](https://github.com/zizmorcore/zizmor) | Static analysis of GitHub Actions workflows: template injection, over-broad permissions, mutable refs | Reads files only; a few audits need network to query GitHub advisories ([Help Net Security](https://helpnetsecurity.com/2026/12/07/zizmor-open-source-github-actions-security)) | Release 1.28.0 listed on docs.rs; 1.25.2 on 2026-05-16 | MIT | maybe: useful for `profile=outil-cli` |

Gap: none. Low priority because we never run the target's workflows.

### 6. Platform behavior: Claude in GitHub Actions

| Item | Finding | Verdict |
| --- | --- | --- |
| [claude-code-action](https://code.claude.com/docs/en/github-actions) | `CLAUDE_CODE_OAUTH_TOKEN` is supported on Pro, Max, Ultra, Team and Enterprise; token comes from `claude setup-token`; runs then use the subscription, not API billing | use |
| Token sharing | The token is tied to the person who generated it; docs advise an API key for shared secrets (source: unverified) | use: personal use only, matches the non-goal in what.md |
| Reliability | A reported issue says the action failed with an OAuth token after a Pro to Max upgrade ([issue 1281](https://github.com/anthropics/claude-code-action/issues/1281)); status unverified | risk: test early |
| Structured verdict | The Agent SDK returns validated JSON via `output_format` with a JSON schema ([docs](https://code.claude.com/docs/en/agent-sdk/structured-outputs)); whether `claude-code-action` exposes it as a step output is unverified | open question |
| Quota | Official docs only say runs use the subscription; a third-party article claims a separate monthly Agent SDK credit ([DEV](https://dev.to/shan_kulkarni/stop-paying-twice-for-claude-use-your-subscription-like-an-api-1nd8)), unverified | open question |

## Similar projects

| Project | What it does | What it lacks for us | What we can reuse or learn |
| --- | --- | --- | --- |
| [claude-code-security-review](https://github.com/anthropics/claude-code-security-review) | Anthropic action reviewing pull request diffs with Claude | Needs an API key; README says it is not hardened against prompt injection and is for trusted PRs only | Confirms our threat model; its false-positive filtering idea |
| Claude Security action | Anthropic's security plugin as an action | A trade article says subscription sign-in does not work in CI, only API or cloud credentials ([DevOps.com](https://devops.com/when-ai-writes-the-code-anthropic-wants-ai-guarding-the-merge)); different action from `claude-code-action`, so to test | Reason to verify the token path early |
| [agent-supply-chain-audit](https://github.com/Felixwang007/agent-supply-chain-audit) | Two scripts that audit a repo URL without executing it | Local scripts, five checks, no CI, no verdict binding | Closest in intent; reuse its checks |
| [audit-skill-supply-chain](https://github.com/FeeeeelixWong/audit-skill-supply-chain) | Skill with baseline, scan and quarantine-then-install flow | Runs on the local machine | The quarantine then install flow |
| [Skill Supply-Chain Security guide](https://developertoolkit.ai/en/ecosystem/skills/skill-security/) | Manual routine: clone, scan, read, install, check the reviewed commit | Manual, not automated | Confirms SHA pinning and "installed copy equals reviewed copy" |
| [depvet](https://github.com/TusharB-07/depvet) | Pre-install check of dependencies for typosquats and install scripts | Dependencies only | Idea of a gate at the moment of install |

Nothing found that combines an agent-triggered run, an ephemeral remote runner and a verdict bound to a commit. Absence in a web search is not proof.

## Gaps and open questions

- Which skills scanner has the best precision on our fixtures? Needs the fixture set and a prototype run.
- Does `claude-code-action` run on `workflow_dispatch` with a subscription token and read-only tools? Prototype step 3.
- How is the verdict returned in a structured form? Test the action outputs, or call the Claude CLI directly in a step.
- What quota does a run consume from the subscription? Check the costs page and observe real runs.
- Which Opengrep rules detect install-time execution reliably? We write them.

## Suggested changes to the foundation documents

- `what.md`: none.
- `how.md`: update scanners to Betterleaks (fallback Gitleaks), add Skill Doctor and SkillSpector, replace semgrep with Opengrep and custom rules. Add a fixture set to "Next steps", before the Claude step. Note that scanners are an attack surface (pinned versions, no-secret job).

## Method

- Searches run: about 13 searches and 11 page fetches, including the earlier check of the GitHub Actions docs, on 2026-12-18.
- Main queries: secrets scanners, Semgrep fork status, GuardDog, agent skill scanners, Snyk agent scan, zizmor, Anthropic security review action, OpenSSF Scorecard, OSV-Scanner, Claude structured output, pre-install vetting tools.
- Sources: official documentation and repository pages where possible; trade press and blogs where noted.
- Limits: no tool installed or run. Release dates come from page copies and articles, some dated weeks earlier. Licenses marked unverified were not checked. Star counts and accuracy claims are not independently verified.
