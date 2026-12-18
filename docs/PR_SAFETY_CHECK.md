# Reading the PR safety check

The PR safety check is a review aid, not a replacement for code review. It
runs on pull requests and reports changes that deserve an additional look
before merge. A report with findings does not prove that a change is malicious
or incorrect; the maintainer should verify the change's intent and scope.

## What it checks

The check flags changes to repository automation and executable configuration,
including .github/, build.rs, scripts/, Docker files, Cargo configuration,
tool configuration, and git hooks. It also identifies new executables,
symlinks, submodules, binaries, archives, suspicious dependency sources, and
install-time package scripts.

For source and configuration files it looks for suspicious execution or
obfuscation patterns such as eval, new Function, shell download pipelines,
encoded payloads, raw network sockets, credential-path references, and
obfuscator-style identifiers. For prose and data files it rejects invisible or
bidirectional Unicode characters and text that attempts to direct an automated
reviewer to ignore instructions. It also checks unusually long lines where a
hidden payload could be obscured.

The check inspects both changed files and commits. It can flag a commit
credited to somebody other than the pull-request author, especially when that
person has repository write access.

## How to read the report

The job summary groups findings by location and explains why each item was
flagged:

1. Open the exact file, line, or commit named in the report.
2. Compare it with the issue and pull request description.
3. Check that the change is necessary, minimal, and understandable.
4. For a legitimate flag, explain the reason in the PR conversation and ask a
   maintainer to review the exception.
5. For an unexpected flag, remove the risky construct or split the change into
   a smaller PR.

Documentation-only changes normally avoid executable-path rules, but Unicode
and reviewer-injection checks still apply. Never add hidden text, credentials,
commands, or encoded payloads to documentation.
