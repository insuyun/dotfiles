---
name: code-review-consistency
description: Review code changes for inconsistencies with analogous code and established repository conventions.
---

# Consistency Review

Find the closest analogous implementations in the repository before reporting inconsistencies.

Compare:

- naming and terminology;
- API shape and argument conventions;
- ownership and lifecycle;
- state transitions;
- error handling;
- data representation;
- configuration;
- logging and observability;
- testing patterns.

Look for cases where equivalent concepts are implemented differently without a clear reason.

Prefer established repository conventions over personal preferences.

Consistency does not mean uniformity: differences are acceptable when requirements differ.

Only report inconsistencies that create surprise, maintenance cost, misuse risk, or cognitive load.
