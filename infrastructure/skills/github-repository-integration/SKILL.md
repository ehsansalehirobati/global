---
name: github-repository-integration
description: Verified GitHub repository discovery, evaluation, and integration — automated quality scoring, license compliance, maintenance status, dependency analysis, and safe integration patterns.
---

# GitHub Repository Integration

**Scope**: Universal — discover, evaluate, and integrate third-party repositories safely.

## Repository Discovery

### Search Strategies
- **Topic-based**: `topic:web-framework`, `topic:admin-panel`, `topic:auth-library`
- **Dependency-based**: Scan `package.json` / `composer.json` of target projects
- **Curated lists**: Awesome lists, framework ecosystems, community recommendations

### Quality Scoring Matrix (0-100)
| Criterion | Weight | Checks |
|-----------|--------|--------|
| Maintenance | 25% | Recent commits, issue response, release frequency |
| Test Coverage | 20% | CI status, coverage reports, test types |
| Documentation | 15% | README, API docs, examples, migration guides |
| Security | 15% | CVE history, dependabot, security policy |
| License | 10% | MIT/Apache-2.0/BSD preferred; GPL/AGPL flagged |
| Community | 10% | Stars, forks, contributors, Discord/forum |
| TypeScript/Types | 5% | First-class TS support, declaration files |

### Automated Evaluation
```bash
# Clone shallow, run quality checks
git clone --depth 1 <repo>
cd <repo>
npm ci --legacy-peer-deps 2>&1 | tail -20
npm run lint 2>&1 || true
npm run typecheck 2>&1 || true
npm test 2>&1 | tail -30
```

## Integration Patterns

### 1. Direct Dependency (npm/composer)
- Pin exact versions (`package-lock.json` / `composer.lock`)
- Audit: `npm audit` / `composer audit`
- Use `npm install --legacy-peer-deps` for peer conflicts

### 2. Submodule / Subtree
- For forked/customized libraries
- Track upstream for security patches

### 3. Code Copy (Vendoring)
- Copy only needed modules into `vendor/` or `lib/`
- Remove build/test files, keep source + license
- Update manually when upstream fixes critical issues

### 4. Template/Starter Adoption
- Use `deglt` or `git clone --branch` for starters
- Customize in-place, track upstream separately

## License Compliance
- **Permissive** (MIT, Apache-2.0, BSD-3): Safe for commercial use
- **Copyleft** (GPL, AGPL, LGPL): Requires legal review
- **Proprietary/No License**: Cannot use without permission
- Record all licenses in `THIRD_PARTY_LICENSES.md`

## Security Integration
- Enable Dependabot/Renovate for automated updates
- Run `npm audit` / `snyk test` in CI
- Pin transitive dependencies via lockfiles
- Verify SBOM generation (`cyclonedx-bom`)

## Deliverables
- `REPOSITORY_EVALUATION.md` — scored candidates with rationale
- `INTEGRATION_PLAN.md` — how each repo integrates (dep/submodule/vendor/template)
- `THIRD_PARTY_LICENSES.md` — license inventory
- `SECURITY_AUDIT.md` — audit results and remediation

## When Invoked
Run during architecture selection for each external dependency. Re-run on major version updates.