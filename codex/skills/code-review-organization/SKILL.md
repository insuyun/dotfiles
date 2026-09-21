---
name: code-review-organization
description: Review code changes for misplaced responsibilities, low file or module cohesion, misleading names, and repository structure that should be split, combined, or moved.
---

# Organization Review

Review changed code for problems in its physical organization across files, modules, and directories.

Inspect nearby and analogous components before judging the structure. Establish how the repository groups responsibilities and names equivalent components.

Look for:

- unrelated responsibilities placed in the same file or module;
- one cohesive responsibility fragmented across files without a concrete benefit;
- file, module, or directory names that misrepresent their contents or role;
- code placed in a layer, package, or domain that does not own the behavior;
- public interfaces mixed with implementation details in ways that obscure boundaries;
- new files that duplicate or bypass an existing organizational home;
- structure that makes ownership, discovery, testing, or future changes materially harder.

Recommend splitting, combining, renaming, or moving code only when the proposed boundary is supported by actual responsibilities and repository conventions. Identify the appropriate destination when recommending a move.

Do not report file size alone, aesthetic preferences, or harmless differences between components with different requirements.

Only report issues introduced by the change that have a concrete maintenance or misuse consequence.
