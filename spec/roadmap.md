# SAFETY.md roadmap

Legend: [x] done, [~] in progress, [ ] not started. Each item has a stable code (`R12`) for use in prompts, commits, PRs and queries, e.g. `complete R12`. Codes are never renumbered or reused; new items take the next unused number.

## North star

SAFETY.md exists to make clinical safety documentation easier to do well, not easier to evade.

The repository should become the canonical source for:

- checked upstream clinical safety references;
- SAFETY.md specification and conventions;
- practical templates and schemas;
- user-invoked agent skills for creating and maintaining high-quality clinical safety documentation close to code.

Nothing here replaces DCB0129, DCB0160, DTAC, medical-device regulation, data-protection law, or professional CSO judgement. The aim is to reduce bland paperwork and increase time spent identifying hazards, mitigating them, evidencing controls, reviewing residual risk, and making software safer for patients.

## Current state

Completed first-pass foundations:

- upstream DCB0129/DCB0160 PDFs and manifests added;
- first-pass Markdown/text extractions added under `upstream/`;
- DUAA2025 readable notes and CSO briefing added under `legislation/`;
- glossary added;
- crosswalks added under `spec/mappings/`;
- executable user-invoked SAFETY.md skills added under `.agents/skills/`;
- skill discovery metadata and project/global installers added: `skills.json`, `scripts/install-skills.sh`, and `scripts/embed-in-project.*`.

## Stage 1 - stabilise source corpus

Goal: make the upstream reference corpus trustworthy enough to build templates and skills against.

- [x] **R1** - Complete DCB0129 compliance assessment provenance and, if practical, add a Markdown-readable structure summary.
- [x] **R2** - Complete DCB0160 compliance assessment provenance and, if practical, add a Markdown-readable structure summary.
- [ ] **R3** - Confirm source URLs and licence/re-use status for `resources/templates/`.
- [ ] **R4** - Confirm source URLs and licence/re-use status for `resources/data-safety/`.
- [ ] **R5** - Confirm provenance/authorship of `assets/risk-matrix.png`.
- [ ] **R6** - Check DCB0129 Markdown extractions against source PDFs and remove/annotate extraction artefacts.
- [ ] **R7** - Check DCB0160 Markdown extractions against source PDFs and remove/annotate extraction artefacts.
- [x] **R8** - Decide whether spreadsheet templates should be rendered as CSV/Markdown tables or retained as binaries plus summaries.
- [ ] **R9** - Keep historical source attribution distinct from current publisher/current-owner wording, especially NHS Digital/NHS England/DHSC transition language.

## Stage 2 - tighten SAFETY.md specification

Goal: turn `spec/specification.md` into a coherent draft that is internally consistent and ready for external review.

- [x] **R10** - Keep `SAFETY.md` rooted in code repositories as the default convention.
- [x] **R11** - Keep the core file set small enough for real teams to adopt.
- [x] **R12** - Preserve tiering so low-risk projects are not forced into excessive ceremony.
- [x] **R13** - Clarify DCB0129 manufacturer/supplier obligations vs DCB0160 deployment/use obligations throughout.
- [x] **R14** - Clarify DUAA2025-relevant concepts without implying the CSO owns information governance, security, interoperability, or data-protection work.
- [x] **R15** - Resolve severity/likelihood/risk-class numeric encoding gotchas against upstream DCB0129/DCB0160 wording. (2.0.0-draft.2: declared `risk-scheme`, example scheme numbered upwards.)
- [x] **R16** - State that a CSO-approved Clinical Risk Management Plan is required at every tier where DCB0129/DCB0160 applies.
- [ ] **R17** - Tag `v2.0.0-draft.1` (af40549) and `v2.0.0-draft.2`, and tag every later draft revision that changes required fields or the hazard-log schema.
- [ ] **R18** - Tell ArcKit's `arckit-uk-nhs` overlay (pinned to af40549 by tractorjuice/arc-kit#1032) about draft.2: risk scheme, numbering direction, `spec-version`, and that its documented deviations are now allowed or covered.
- [ ] **R19** - Decide whether to keep or comment on ArcKit's DTAC AI supplement (left for domain review in tractorjuice/arc-kit#1032).
- [x] **R20** - Add glossary links from README and specification.
- [ ] **R21** - Align glossary terms with upstream DCB0129/DCB0160 definitions where available.
- [x] **R22** - Decide whether `relevant IT provider` status is required, optional, or conditional in core `SAFETY.md`.
- [x] **R23** - Decide whether `Applicable standards and assurance domains` belongs in the core spec or only higher-tier templates.

## Stage 3 - build modern SAFETY.md templates

Goal: produce usable, low-friction templates from this repo’s current source corpus, not from legacy accumulated templates.

- [x] **R24** - Treat the old `dcb0129-template` as historical input only.
- [x] **R25** - Design new first-pass canonical templates for:
  - [x] **R26** - `SAFETY.md`
  - [x] **R27** - `SAFETY-CASE.md`
  - [x] **R28** - `HAZARD-LOG.md`
  - [x] **R29** - `SAFETY-PLAN.md`
- [x] **R30** - Include applicable standards and assurance domains.
- [x] **R31** - Include manufacturer/deployer/operator/maintainer/relevant-IT-provider role declarations.
- [x] **R32** - Include prompts for hazards arising from interoperability, portability, access to information, information security, analytics, AI/ML, and secondary use of data.
- [x] **R33** - Avoid default claims that a project is “compliant”; use “intended to support evidence of compliance” until reviewed and signed off.
- [x] **R34** - Preserve useful starter-hazard patterns while making clear they are prompts, not completed analysis.
- [ ] **R35** - Remove accidental RCPCH, Digital Growth Charts, Turva, Baw Medical, NHSX, or obsolete NHS Digital present-tense hangovers unless deliberately retained as provenance.

## Stage 4 - test and grow the skills

Goal: prove the user-invoked skills on real repositories and improve them based on observed gotchas.

- [ ] **R36** - Test `safety-md-csmf` on `calc`.
- [ ] **R37** - Test the skill pack on one historical Turva/RCPCH-derived repo.
- [ ] **R38** - Test on one low-risk informational health app.
- [ ] **R39** - Test on one deployment-style repo.
- [ ] **R40** - Test on one AI/ML-adjacent or analytics-adjacent repo.
- [ ] **R41** - Capture repeated failures in each skill’s `Common Gotchas` section.
- [ ] **R42** - Improve reference files and templates based on test outputs.
- [ ] **R43** - Validate that user-invoked behaviour works as intended and skills do not auto-fire.
- [ ] **R44** - Test global install from this repo into `~/.agents/skills/`.

## Stage 5 - distribution and packaging

Goal: make SAFETY.md installable and useful across agent harnesses without duplicating skill logic by hand.

- [ ] **R45** - Add explicit skill-pack versioning and compatibility metadata.
- [ ] **R46** - Decide whether Claude Code distribution should be a direct SAFETY.md plugin, an ArcKit overlay update, or both.
- [ ] **R47** - Prototype Claude Code plugin layout if direct distribution is preferred.
- [ ] **R48** - Create a converter plan for Codex/OpenCode/Gemini/Copilot if demand exists.
- [x] **R49** - Keep `.agents/skills/` as canonical skill source and generate/install shared support material from it where practical.
- [x] **R50** - Add public installation docs for project-local and global installs.
- [x] **R51** - Add project bootstrap scripts that install Agent Skills plus a harness-neutral `.safety-md/START-HERE.md` fallback.
- [ ] **R52** - Test project bootstrap on macOS/Linux, Windows PowerShell, and at least one agent without native skill discovery.
- [ ] **R53** - Consider a `dist/` layout only once the canonical skill behaviour is stable.

## Stage 6 - licensing and release readiness

Goal: make the repository safe and clear for public reuse.

- [ ] **R54** - Confirm OGL or other licence/re-use status for all upstream NHS/NHS England/NHS Digital material.
- [x] **R55** - Clarify that original SAFETY.md authored material is CC-BY-SA-4.0 International unless otherwise stated.
- [x] **R56** - Confirm commercial reuse wording and attribution requirements.
- [~] **R57** - Add SPDX-style licence markers or frontmatter where practical. (`REUSE.toml` covers original material; upstream files wait on R3, R4 and R56.)
- [x] **R70** - Transfer the repository to the Open Health Technology Foundation: update repository URLs in docs, scripts, `SECURITY.md` and `REUSE.toml`, adopt OHTF's DCO and security policies, and tell downstream users such as ArcKit. (Done November 2026: transferred to `ohtf/SAFETY.md`, URLs and policies updated, listed as a Foundation Project on openhealthtechnology.org and the OHTF GitHub profile, house-style link updated. ArcKit not told directly; it reaches the repository through GitHub's redirect.)
- [x] **R71** - Decide whether the installer scripts in `scripts/` should carry a software licence rather than CC-BY-SA-4.0, which Creative Commons does not recommend for software. (Decided: MIT, with SPDX headers in each script.)
- [ ] **R58** - Add repository-level versioning for:
  - [ ] **R59** - SAFETY.md specification version;
  - [ ] **R60** - upstream reference snapshot date;
  - [ ] **R61** - skill pack version;
  - [ ] **R62** - template/schema version.
- [ ] **R63** - Prepare an initial tagged release once Stage 1–4 have enough review evidence.

## Stage 7 - research: QMS and the path to medical-device regulation

Goal: understand what a SAFETY.md user would need beyond DCB0129/DCB0160 if they go on to place software on the market as a medical device under UK MDR / EU MDR, and how SAFETY.md can make that step easier without claiming to replace a quality management system (QMS). Prompted by a webinar on QMS setups, including GitHub-based ones.

- [ ] **R64** - ISO 13485 (medical-device QMS): find out what certification involves and how a Git/GitHub-based QMS can meet it. Work out how SAFETY.md files, history and evidence could feed an ISO 13485 QMS, and write guidance for users who want to go as far as MDR.
- [ ] **R65** - Scarlet Comply: find out what it is (believed to be a QMS product or service), what it offers, and whether it is relevant to SAFETY.md users.
- [ ] **R66** - IEC 62304 (medical-device software lifecycle processes): find out what the processes are, including software safety classification, and how they map onto SAFETY.md and ordinary Git workflows. Consider a crosswalk under `spec/mappings/`.
- [ ] **R67** - BSI: confirm its role (believed to be ISO 13485 certification and UK Approved Body / EU Notified Body conformity assessment) and what a SAFETY.md user would need to present to it.
- [ ] **R68** - OpenRegulatory: review its free QMS templates, their licence, and whether SAFETY.md should link to them, align with them, or avoid duplicating them.
- [ ] **R69** - IPEM: review its Creative Commons licensed templates, confirm the licence and its compatibility with CC-BY-SA-4.0, and decide whether to reference or reuse them.
