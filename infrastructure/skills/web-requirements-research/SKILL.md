---
name: web-requirements-research
description: Systematic project requirements research — stakeholder interviews, feature discovery, technical constraints mapping, compliance requirements, performance budgets, accessibility targets, and architecture decision records.
---

# Web Requirements Research

**Scope**: Universal — applies to any web project before architecture selection.

## Process

1. **Stakeholder Discovery**
   - Identify all stakeholders (business, technical, ops, compliance)
   - Conduct structured interviews using `RESEARCH_TEMPLATE.md`
   - Document pain points, success criteria, and constraints

2. **Feature Taxonomy**
   - Enumerate all user-facing features with MoSCoW prioritization
   - Map features to technical components (frontend, backend, database, auth, integrations)
   - Identify cross-cutting concerns (logging, monitoring, security, i18n)

3. **Technical Constraints Mapping**
   - Hosting environment (shared hosting, VPS, serverless, edge)
   - Runtime constraints (PHP, Node.js, Python, static, container)
   - Database availability (MySQL, PostgreSQL, SQLite, managed)
   - CDN, SSL, DNS, email delivery capabilities
   - Regional/compliance requirements (GDPR, Iranian data residency, Enamad)

4. **Non-Functional Requirements**
   - Performance budgets: LCP < 2.5s, CLS < 0.1, TBT < 200ms
   - Accessibility: WCAG 2.1 AA minimum
   - SEO: Technical + content requirements
   - Security: OWASP Top 10, CSP, rate limiting
   - Scalability: Expected traffic, growth trajectory

5. **Architecture Decision Records (ADR)**
   - Document each major decision with context, options, decision, consequences
   - Store in `docs/adr/` with markdown format
   - Review before architecture selection phase

## Deliverables
- `REQUIREMENTS.md` — consolidated requirements document
- `CONSTRAINTS.md` — technical constraints and budgets
- `ADR/` — architecture decision records
- `FEATURE_TAXONOMY.md` — prioritized feature map

## When Invoked
Run at project inception before any architecture or technology decisions. Output feeds directly into `web-architecture-selection`.