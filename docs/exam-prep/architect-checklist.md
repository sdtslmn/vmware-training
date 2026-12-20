# Architect checklist

The architect exam tests decisions. You get a scenario with requirements and constraints, and you pick the design that fits. Practise by writing short design notes, not by memorising settings.

## Design skills

- [ ] Turn a business need into testable requirements, constraints and assumptions. ([Design method](../pro/design-method.md))
- [ ] Record each decision with options, choice, reason and risk. ([Design method](../pro/design-method.md))
- [ ] Size compute, memory and storage with growth and failure capacity. ([Sizing](../pro/sizing.md))
- [ ] Choose availability features for a stated RPO and RTO. ([DR design](../pro/disaster-recovery.md), [HA](../intermediate/ha-admission-control.md))
- [ ] Choose storage type and policies for a workload mix. ([vSAN in depth](../pro/vsan-advanced.md), [Storage policies](../intermediate/storage-policies.md))
- [ ] Design network segmentation, overlay and firewall rules. ([NSX in depth](../pro/nsx-advanced.md))
- [ ] Plan an upgrade with order, checks and rollback. ([Upgrade planning](../pro/upgrade-planning.md))
- [ ] Design for security, monitoring, backup and operations. ([Security](../intermediate/security-hardening.md), [Runbooks](../pro/runbooks.md))
- [ ] Describe the VCF domain model and when to use it. ([VCF overview](../pro/vcf-overview.md))

## Practice

1. Pick three small scenarios, for example a branch office, a mid-size company, and a two-site setup.
2. For each, write a one-page design: requirements, five decisions, sizing, risks.
3. Review each decision: which requirement does it serve, and what did you give up?
4. Test one design in the lab if you can, and note what surprised you.

## Typical traps

- A choice that meets performance but breaks a stated constraint, such as existing hardware
- Ignoring failure capacity in sizing
- Using a stretched design when the link cannot meet the latency requirement
- Forgetting operations: backup, patching and monitoring
- Choosing the newest feature when the scenario asks for the simplest fit
