---
name: code-review-readability
description: Review code changes for readability problems including excessive nesting, unclear control flow, overly complex functions, poor naming, and missing explanations for non-obvious behavior.
---

# Readability Review

Review changed code for unnecessary cognitive complexity.

Look for:

- excessive nesting that could be reduced with guard clauses or early returns;
- unnecessary `else` after `return`, `continue`, `break`, or `throw`;
- functions doing multiple distinct phases or responsibilities;
- control flow that is difficult to follow;
- complex boolean expressions or multiple negations;
- variables repeatedly changing meaning;
- vague or misleading names;
- non-obvious invariants, ordering requirements, compatibility behavior, or workarounds that need explanation;
- dense or clever code where a simpler equivalent would be easier to understand.

Prefer:

- shallow control flow;
- a clearly visible normal path;
- meaningful intermediate names;
- coherent function boundaries;
- comments explaining why, not what.

Do not apply mechanical rules such as maximum function length or always preferring early return.

Only report issues that materially increase cognitive load or make future modification error-prone.
