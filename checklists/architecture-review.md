# Gate 3 — Architecture Review Checklist

**Validates**: Architecture Document (AES-ARCH)

**Owner**: Solution Architect

---

## Completeness

- [ ] Architecture goals and constraints are documented
- [ ] System context diagram (C4 Level 1) is present
- [ ] Container architecture (C4 Level 2) is defined
- [ ] Technology stack is documented with rationale
- [ ] Security architecture is addressed
- [ ] Deployment architecture is addressed
- [ ] ADRs document key decisions
- [ ] Trade-offs and risks are documented

## Consistency

- [ ] Architecture aligns with PRD requirements
- [ ] No contradictions between sections
- [ ] Technology choices are compatible with each other

## Traceability

- [ ] Every significant PRD requirement is addressed
- [ ] ADRs are linked to specific decisions in the architecture

## Scalability

- [ ] Scaling strategy is documented
- [ ] Potential bottlenecks are identified
- [ ] Caching strategy is defined (if applicable)

## Security

- [ ] Authentication method is defined
- [ ] Authorization model is defined
- [ ] Encryption (at rest and in transit) is addressed
- [ ] Secrets management is addressed

## Feasibility

- [ ] Technology choices are viable for the team
- [ ] Timeline and budget constraints are respected
- [ ] Third-party dependencies are acceptable

## Decision

- [ ] Approved
- [ ] Approved with Recommendations
- [ ] Revision Required
