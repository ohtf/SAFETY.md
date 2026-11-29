# Security policy

Report security vulnerabilities privately through GitHub: open the repository's **Security** tab and choose **Report a vulnerability** ([direct link](https://github.com/pacharanero/SAFETY.md/security/advisories/new)). Do not open a public issue for a vulnerability.

## In scope

- The installers in `scripts/`, which copy files into other projects.
- The agent skills in `.agents/skills/` and the bundle installed into `.safety-md/`, for example instructions that could make an agent run unintended commands, leak data, or write outside the target project.

## Out of scope

Errors in the specification, templates, or summaries of DCB0129, DCB0160, DTAC, or legislation are not security issues. Report them as public issues so that everyone can see the correction. If an error could lead teams to produce unsafe clinical safety documentation, say so in the issue title.

## Supported versions

Only the current `main` branch is supported. The specification is a draft and has no released versions yet.

## Response

This is a small volunteer-maintained project. Reports are acknowledged as soon as practical, and fixes are released on `main` with credit to the reporter unless they prefer otherwise.
