# Design method

A design says what you will build, why, and what you gave up. A good one is short enough to be read and specific enough to be built from.

## The flow

```mermaid
flowchart LR
    R[Requirements] --> C[Constraints and assumptions] --> D[Design decisions] --> V[Validation] --> O[Operations handover]
```

## Requirements

Write them as testable sentences, and split them:

| Type | Example |
|---|---|
| Availability | A host failure must not stop service. Recovery within 15 minutes |
| Performance | 95 percent of storage reads under 5 ms |
| Manageability | Patching without downtime |
| Security | Admin access logged, and time-limited |
| Recoverability | Restore point at most 24 hours old, in a second site |

## Constraints and assumptions

- A **constraint** is fixed: existing licences, rack space, a vendor standard.
- An **assumption** is something you believe but have not proved: "the network team will provide a 10 GbE link". Write down who confirms each one.

## Decisions

For each major choice, record in a table:

| Decision | Options | Choice | Reason | Risk |
|---|---|---|---|---|
| Storage | vSAN, shared array | vSAN | Simpler operation, meets latency | Needs enough hosts for failure policy |

Leave out choices nobody could argue about.

## Validation

Map every requirement to a test. If no test exists, the requirement is not done. Run failure tests: pull a host, break a link, fail a datastore, and record what happened.

## Handover

A design is not finished until the team has a runbook, a monitoring plan, a backup plan and a patching plan. See [runbooks](runbooks.md).

## Exercise

Write a two-page design for a three-host cluster for a small business with one site. List five requirements, three constraints, and four decisions with reasons.
