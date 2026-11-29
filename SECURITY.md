# Security policy

Do not report suspected vulnerabilities in public issues, discussions or pull requests. Report them privately, either:

- through GitHub's private vulnerability reporting: the repository's **Security** tab, then **Report a vulnerability** ([direct link](https://github.com/ohtf/SAFETY.md/security/advisories/new)); or
- by email to [security@openhealthtechnology.org](mailto:security@openhealthtechnology.org).

This repository follows the [Open Health Technology Foundation security policy](https://openhealthtechnology.org/community/security/), which sets out what to include, response times and disclosure. The notes below add the scope for this repository.

## In scope

- The installers in `scripts/`, which copy files into other projects.
- The agent skills in `.agents/skills/` and the bundle installed into `.safety-md/`, for example instructions that could make an agent run unintended commands, leak data, or write outside the target project.

## Out of scope

Errors in the specification, templates, or summaries of DCB0129, DCB0160, DTAC, or legislation are not security issues. Report them as public issues so that everyone can see the correction. If an error could lead teams to produce unsafe clinical safety documentation, say so in the issue title.

## Supported versions

Only the current `main` branch is supported. The specification is a draft and has no released versions yet.
