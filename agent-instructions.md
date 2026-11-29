# Agent instructions

SAFETY.md is a draft specification, template set, and user-invoked agent skill pack for repository-native clinical safety documentation under NHS DCB0129 and DCB0160. It is not a clinical safety process in itself, not legal or regulatory advice, and not a substitute for a Clinical Safety Officer (CSO).

This file is the entry point for AI coding agents. Read it before changing anything.

## Read first

- [README.md](README.md) - purpose, files and tiering, installation.
- [spec/specification.md](spec/specification.md) - the specification. Changes between draft revisions go in [spec/CHANGELOG.md](spec/CHANGELOG.md).
- [spec/roadmap.md](spec/roadmap.md) - planned work. Items have status checkboxes and stable `R<number>` codes; never renumber or reuse a code, and give new items the next unused number.
- [queries.md](queries.md) - open questions that need a human decision.
- [GLOSSARY.md](GLOSSARY.md) - canonical terms. Upstream DCB0129/DCB0160 definitions win.
- [pacharanero/house-style](https://github.com/pacharanero/house-style/blob/main/AGENTS.md) - cross-repo standards, especially `writing.md`, `specs.md`, `skills.md`, and `clinical-safety.md`.

## Core invariants

- Never claim that a project is compliant, approved, or safe because SAFETY.md files exist. Compliance needs completed work, evidence, review, and CSO sign-off.
- Never invent CSO names, registrations, approvals, evidence, risk acceptance, or clinical context. Unknowns stay `[PENDING]`.
- Keep DCB0129 (manufacturer) and DCB0160 (deployer) responsibilities distinct.
- Statements about DCB0129, DCB0160, DTAC, legislation, or medical-device regulation must be checked against the primary source in `upstream/`, `resources/`, `legislation/`, or the publisher's current page, and cited by requirement or question number. Do not rely on memory.
- `resources/` holds upstream source files and `upstream/` holds renderings of them. Do not edit their substance; record provenance in the folder manifests.
- When a required field, field meaning, or the hazard-log schema changes, bump the draft revision in `spec/specification.md`, record it in `spec/CHANGELOG.md`, and update `templates/`, `examples/`, and any affected skill in the same change.
- Skills under `.agents/skills/` stay user-invoked (`disable-model-invocation: true`).

## Workflow and validation

There is no build, test suite, or CI. Before committing:

- Check that YAML frontmatter you touched still parses, for example `python3 -I -c "import yaml,sys; yaml.safe_load(open(sys.argv[1]).read().split('---')[1])" templates/HAZARD-LOG.md`.
- If you changed `scripts/`, `templates/`, `spec/`, or skills, run `sh scripts/embed-in-project.sh --project "$(mktemp -d)"` and check the output.
- Run `reuse lint`. The only files it should report are upstream material under `resources/` and `upstream/`, and `assets/risk-matrix.png`, until their licences are confirmed. New original files must fall under a `REUSE.toml` annotation. New scripts are MIT and carry the same SPDX header as the existing ones in `scripts/`.
- Follow house-style `writing.md`: no hard-wrapping, hyphens not emdashes, sentence-case headings, British English.

## Git workflow

- Sign off every commit under the Developer Certificate of Origin (`git commit -s`), as OHTF requires.
- Commit each validated coherent parcel directly to `main` using conventional commits (`docs:`, `feat(spec):`, `fix(templates):`, `chore:`). Commits before November 2026 used plain imperative subjects.
- Push only when the user asks.
- Use a descriptive branch and PR when the user wants to review a change first, such as a specification change for CSO review. PR descriptions open with a two-or-three-line summary and fold the rest into `<details><summary>`.
- Stage files by name. The user often has uncommitted work in progress.

## Documented exceptions to house style

- `scripts/` holds user-facing installers that public instructions tell people to run, not repeated development processes, so it is not renamed to `s/`.
- This repository has no root `SAFETY.md` of its own: it is documentation and tooling, not a Health IT System. The example file lives in `examples/`.
- `queries.md` lives at the root rather than in `spec/` because many files link to it.

## Publicity

- Owner: Open Health Technology Foundation (repository at `ohtf/SAFETY.md` since November 2026). Follow OHTF's contributing and security policies at [openhealthtechnology.org](https://openhealthtechnology.org/community/).
- Channels: OHTF on [X](https://x.com/ohtfdotorg) and [Bluesky](https://bsky.app/profile/openhealthtech.bsky.social), the [project page](https://openhealthtechnology.org/projects/safety-md/), and the OHTF mailing list on Open Health Hub; amplified by Marcus Baw's personal accounts.

Suggest a post at milestones per [house-style publicity](https://github.com/pacharanero/house-style/blob/main/publicity.md). Never post without approval.

## Approval required

Ask before pushing tags, publishing releases, changing GitHub repository settings, deleting branches, force-pushing, or posting to other repositories (for example issues on ArcKit).
