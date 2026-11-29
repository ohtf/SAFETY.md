# SAFETY.md

**SAFETY.md** is a repository-native convention for clinical safety documentation in software projects.

Status: draft specification (`2.0.0-draft.2`), in active development and not yet externally reviewed. See the [roadmap](./spec/roadmap.md).

It follows the pattern of familiar root-level files such as `README.md`, `LICENSE`, `SECURITY.md`, `CONTRIBUTING.md`, and `CODE_OF_CONDUCT.md`: put the important project information where developers, reviewers, clinical safety officers, and automated tools can actually find it.

The core principle is:

> **Safety close to code.**

Clinical safety documentation should live close to the software, release history, issues, pull requests, tests, and operational evidence that affect patient safety.

## Files and tiering

Put a `SAFETY.md` file at the root of your repository, then add files as the clinical risk grows. The Clinical Safety Officer (CSO) decides the tier.

| Tier | Typical project | Files |
|---|---|---|
| 1 | Low-risk tools, reference apps, decision support with no direct clinical action | `SAFETY.md` only, with the plan, hazard table and safety argument as sections |
| 2 | Moderate-risk clinical software, tools that inform clinical decisions | `SAFETY.md` + `SAFETY-CASE.md` + `HAZARD-LOG.md`, with the plan as a section or as `SAFETY-PLAN.md` |
| 3 | High-risk or regulated medical devices, Software as a Medical Device | All four files, including `SAFETY-PLAN.md` |

What each file holds:

- `SAFETY.md` - the front door: product, version, CSO, roles, applicable standards, status, and links to everything else.
- `SAFETY-CASE.md` - the argument and evidence that the product is acceptably safe for its intended use.
- `HAZARD-LOG.md` - hazards, controls and risk scores, as YAML plus a readable table, or a link to a labelled issue tracker.
- `SAFETY-PLAN.md` - the Clinical Risk Management Plan: process, responsibilities, risk scheme and acceptability criteria.

Wherever DCB0129 or DCB0160 applies, the plan, hazard log and safety case are needed at every tier. Tiers only decide how they are split across files.

Larger projects can keep the other files in `safety/` or `docs/safety/`, with root `SAFETY.md` as the front door. Programmes that span several repositories should still give each code repository a root `SAFETY.md` that points to the relevant safety case, hazard log and evidence.

Start from the [`templates/`](./templates/), or let an agent draft them for you ([Getting started with an LLM](#getting-started-with-an-llm)). The full rules are in the [specification](./spec/specification.md).

## Getting started with an LLM

**Fastest route:** open your software project in an AI coding agent and ask it to clone this repository, then run the project installer against the currently open project. The installer adds user-invoked skills plus a `.safety-md/` bundle that works even when the agent cannot discover skills.

```sh
git clone https://github.com/ohtf/SAFETY.md.git
cd SAFETY.md
sh scripts/embed-in-project.sh --project "/absolute/path/to/your/project"
```

Windows PowerShell: `.\scripts\embed-in-project.ps1 -Project "C:\path\to\your\project"`

Then reopen the project and explicitly invoke `safety-md-router` or `safety-md-csmf`. If no skills appear, tell the agent: **“Read `.safety-md/START-HERE.md` and follow it.”** Treat generated files as drafts: unknowns stay `[PENDING]`, and the LLM must not invent evidence, approval, compliance, risk acceptance, or CSO sign-off.

For clone/download instructions, a copy-and-paste setup prompt, Windows help, verification, updates, and the first safety session, see **[Getting started with SAFETY.md and an LLM](./docs/getting-started-with-llms.md)**.

## Aim

SAFETY.md is intended to make clinical safety documentation easier to do well, not easier to evade.

The aim is to take NHS England clinical safety standards and related UK health IT guidance, then turn them into practical, repository-native conventions that help manufacturers and deploying organisations comply with the rules while wasting as little time as possible on bland documentation.

The time saved should be redirected toward the work that actually makes software safer for patients:

- identifying hazards;
- understanding clinical context;
- designing and evidencing mitigations;
- reviewing residual risk;
- keeping safety evidence close to code, releases, issues, pull requests, and operational reality.

Nothing in this repository is intended to circumvent, dilute, or replace applicable regulations, information standards, clinical safety standards, medical-device obligations, data-protection duties, or professional Clinical Safety Officer judgement.

SAFETY.md is an implementation and evidence pattern for doing the required work in a modern software workflow.

## Policy and research

- [Regulate the risk, not the repository](./docs/regulate-the-risk-not-the-repository.md) examines the medical-device health institution exemption, its relationship with DCB0129 and DCB0160, the available incident evidence, and the case for a governed community pathway for reusable open-source medical-device software.
- [Finding hidden clinical spreadsheet incidents](./docs/foi-clinical-spreadsheet-incidents.md) proposes a reproducible Freedom of Information protocol for testing how often spreadsheets and locally developed calculation tools appear in recorded patient-safety incidents.

## Repository map

| Path | Purpose |
|---|---|
| [`spec/`](./spec/) | Draft SAFETY.md specification, mappings, and design notes. |
| [`examples/`](./examples/) | Illustrative filled-out SAFETY.md files. |
| [`spec/roadmap.md`](./spec/roadmap.md) | Current roadmap and work plan. |
| [`GLOSSARY.md`](./GLOSSARY.md) | Shared terminology for clinical safety, SAFETY.md, and related legislation. |
| [`resources/`](./resources/) | Upstream source files, manifests, checksums, and provenance. |
| [`upstream/`](./upstream/) | First-pass Markdown/text renderings of upstream source documents. |
| [`templates/`](./templates/) | First-pass SAFETY.md-native starter templates. |
| [`legislation/`](./legislation/) | Readable reconstructions and role-specific briefings for relevant legislation. |
| [`.agents/skills/`](./.agents/skills/) | Executable project-local SAFETY.md skills. All are user-invoked. |
| [`scripts/`](./scripts/) | Installers that embed the skills and reference bundle into another project. |
| [`docs/`](./docs/) | Getting-started guide, policy papers, and research protocols. |
| [`queries.md`](./queries.md) | Open questions requiring human confirmation. |

## Current upstream focus

This repository is becoming the canonical working corpus for:

- DCB0129 manufacturer-side clinical risk management;
- DCB0160 deployment/use-side clinical risk management;
- upstream clinical safety templates and guidance;
- readable DUAA2025 / health information-standard implications;
- SAFETY.md-native templates, schemas, evidence-pack conventions, and agent skills.

Older separate repositories should be treated as historical inputs unless explicitly incorporated here.

## Relationship to DCB0129, DCB0160, ISO 14971, and DUAA2025

SAFETY.md does not replace DCB0129 or DCB0160. It provides a practical way to organise evidence and documentation that may support compliance with them.

ISO 14971 medical-device risk-management evidence can support SAFETY.md work where relevant, but it does not automatically satisfy DCB0129 or DCB0160. SAFETY.md keeps these assurance domains explicit rather than blending them into a single vague “compliance” claim.

The Data (Use and Access) Act 2025 strengthens the wider health/care information-standards context, including standards that may apply to software, code, IT services, interoperability, portability, storage/access to information, and information security. SAFETY.md should help clinical safety evidence sit alongside those assurance domains without pretending the CSO owns them all.

See:

- [`spec/mappings/dcb0129-to-safety-md.md`](./spec/mappings/dcb0129-to-safety-md.md)
- [`spec/mappings/dcb0160-to-safety-md.md`](./spec/mappings/dcb0160-to-safety-md.md)
- [`spec/mappings/iso14971-dcb-to-safety-md.md`](./spec/mappings/iso14971-dcb-to-safety-md.md)
- [`spec/mappings/duaa2025-to-safety-md.md`](./spec/mappings/duaa2025-to-safety-md.md)
- [`legislation/cso-briefing-data-use-and-access-act-2025.md`](./legislation/cso-briefing-data-use-and-access-act-2025.md)

Terminology is tracked in [`GLOSSARY.md`](./GLOSSARY.md).

## Document control

Git-based document control is still document control.

SAFETY.md uses commits, branches, pull requests, reviews, approvals, tags, releases, and repository history to implement the aims of document control in a way that fits modern software development.

## Skills and installation

Executable SAFETY.md skills live in [`.agents/skills/`](./.agents/skills/). They are user-invoked, so clinical safety and regulatory workflows only run when the user deliberately chooses them. Install them into a project as shown in [Getting started with an LLM](#getting-started-with-an-llm).

For personal skills available across projects, use `scripts/install-skills.sh --scope global`. The older `scripts/install-zed-skills.sh` name remains as a compatibility wrapper. [`spec/skills/distribution.md`](./spec/skills/distribution.md) describes the planned path toward native Claude Code, Codex, OpenCode, Gemini, Copilot, and other harness packages.

## Contributing

SAFETY.md is an [Open Health Technology Foundation](https://openhealthtechnology.org) project and follows the [OHTF contributing guide](https://github.com/ohtf/.github/blob/main/CONTRIBUTING.md): sign off your commits under the [Developer Certificate of Origin](https://openhealthtechnology.org/community/dco/) (`git commit -s`), and never include real patient data. Open an issue to discuss proposed changes before sending a pull request. Changes to required fields or tiering should be discussed with the clinical safety community first.

## Licence

Original SAFETY.md material is copyright Marcus Baw, Baw Medical Ltd, and the Open Health Technology Foundation, and licensed under [CC-BY-SA-4.0](https://creativecommons.org/licenses/by-sa/4.0/). Scripts are licensed under MIT. Upstream NHS, legislation, and other third-party material under `resources/` and `upstream/` keeps its own terms. See [LICENSE.md](./LICENSE.md).
