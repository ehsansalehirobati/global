---
name: web-automated-testing
description: Complete automated testing strategy — unit tests, integration tests, E2E with Playwright/Cypress, visual regression, test data management, CI/CD pipeline integration, flaky test mitigation, and coverage thresholds for web applications.
---

# Web Automated Testing

**Scope**: Universal — testing strategy for any web application.

## Test Pyramid (70/20/10)

| Level | Ratio | Scope | Tooling |
|-------|-------|-------|---------|
| **Unit** | 70% | Individual functions, utilities, helpers, pure components | Jest (TS), Vitest, Mocha, Ava |
| **Integration** | 20% | Component render + interactions, API endpoints, DB operations | React Testing Library, Vitest, SuperTest, Prisma raw |
| **E2E** | 10% | Critical user journeys (signup, checkout, login, form submit) | Playwright, Cypress, TestCafe |

## Unit Testing

### Jest/Vitest Configuration
```typescript
// vitest.config.ts
import { defineConfig } from 'vitest/config';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  test: {
    globals: true,
    environment: 'jsdom',
    coverage: { reporter: ['text', 'json', 'html'] },
    alias: { '@': filePath => resolve(filePath, { baseDir: import.meta.url }) },
    deps: { inline: ['@testing-library/jest-dom'] }
  }
});
```

### Unit Test Patterns
| Pattern | Example | Rationale |
|---------|---------|-----------|
| Arrange-Act-Assert | `test('calc', () => { const r = add(2,2); expect(r).toBe(4); })` | Readability, consistency |
| Snapshot | `expect(element).toMatchSnapshot()` | DOM regression catch |
| Mock dependencies | `jest.mock('./api')` | Isolate unit |
| Property-based | `forAll(fromArbitrary(int(1,100)), n => add(n, 0) === n)` | Edge cases |

### Coverage Thresholds
- **Statements**: ≥ 80%
- **Functions**: ≥ 90%
- **Lines**: ≥ 80%
- **Branches**: ≥ 70%

## Integration Testing

### Component Integration (React Testing Library)
```typescript
test('renders form with validation', () => {
  render(<MyForm />);
  userEvent.type(screen.getByLabelText('email'), 'invalid');
  expect(screen.getByText('Enter a valid email')).toBeInTheDocument();
  userEvent.click(screen.getByRole('button', { name: 'submit' }));
  expect(screen.getByText('Enter a valid email')).toBeInTheDocument();
});
```

### API Integration
```typescript
test('returns 422 on validation failure', async () => {
  const res = await request(app).post('/api/users').send({ email: 'not-an-email' });
  expect(res.status).toBe(422);
  expect(res.body.error.code).toBe('VALIDATION_ERROR');
});
```

### Database Integration
```typescript
test('creates user with audit', async () => {
  const { count } = await User.count();
  await User.create({ name: 'Test', email: 'test@example.com' });
  const user = await User.findOne({ email: 'test@example.com' });
  expect(user.audit.created_at).toBeDefined();
  expect(count + 1).toBe(await User.count());
});
```

## End-to-End Testing (Playwright)

### Test Structure (Playwright + TypeScript)
```typescript
import { test, expect, chromium } from '@playwright/test';

test.describe('Authentication', () => {
  test('signup with valid data', async ({ page }) => {
    await page.goto('/signup');
    await page.fill('input[name="email"]', 'user@example.com');
    await page.fill('input[name="password"]', 'SecurePass123!');
    await page.click('button:has-text("Create Account")');
    await expect(page).toHaveURL('/dashboard');
    await expect(page.locator('.welcome')).toContainText('Welcome');
  });

  test('fails with invalid email', async ({ page }) => {
    await page.goto('/signup');
    await page.fill('input[name="email"]', 'not-an-email');
    await page.click('button:has-text("Create Account")');
    await expect(page.locator('.error')).toContainText('Enter a valid email');
  });
});
```

### Test Hooks & Best Practices
- `test.beforeEach`: Login as test user, reset DB state
- `test.afterEach`: Screenshot on failure, log session
- `test.fail`: Full-page screenshot, video recording
- `test.describe.sequential`: For tests requiring strict ordering
- `test.slow()`: Mark slow tests (> 5s) for monitoring

### Fixtures & Test Data
- **Factories**: `factory-girl` (JS), `casual` for random data
- **Fixtures**: JSON files per test scenario
- **Database seeds**: Per-test cleanup via `beforeEach` / `afterEach`
- **Env vars**: `.env.test` — separate from `.env.local`

### Flaky Test Mitigation
| Cause | Mitigation |
|-------|------------|
| Timing | `await waitFor()`, `test.slow()` with increased timeout |
| Non-deterministic data | Factories with fixed seeds, `beforeEach` cleanup |
| Test interference | `test.resetDB`, separate DB per test file, `test.afterEach` rollback |
| External deps | Mock with `page.route()`, use test servers, timeouts |
| Browser cache | `page.context().clearCookies()` in `beforeEach` |

### CI/CD Integration (GitHub Actions)
```yaml
name: Test

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: '20' }
      - run: npm ci --legacy-peer-deps
      - run: npm run lint
      - run: npm test -- --reporter=verbose
      - run: npm run test:e2e  # playwright test
      - uses: codecov/codecov-action@v4  # coverage
```

## Visual Regression Testing

### Chromatic / Storybook
- Storybook + Chromatic for component visual regression
- Diff against baseline, flag changes
- Exclude known changes (animations, responsive breakpoints)

### Playwright Pixel Diff
```typescript
test('visual regression', async ({ page }) => {
  await page.goto('/dashboard');
  await expect(page).toHaveScreenshot('dashboard.png', {
    maxPixelRatio: 0.1, // 10% tolerance
    fullPage: true,
  });
});
```

## Test Data Management

### Per-Test Isolation
- **SQLite in-memory**: Fast, reset per test file
- **Transaction rollback**: Begin/afterEach, never commit
- **Dedicated test databases**: `app_test` separate from dev/prod

### Factories (TS Example)
```typescript
factory.define('User', User, {
  name: faker.name.fullName(),
  email: faker.internet.email(),
  password: faker.internet.password(),
  createdAt: faker.date.past(),
});

// Usage
const user = await factory('User')().save();
```

## Deliverables
- `TEST_PLAN.md` — pyramid, scope, tooling decisions
- `UNIT_TEST_SETUP.md` — Jest/Vitest config, coverage thresholds
- `INTEGRATION_TEST_SETUP.md` — RTL, API test patterns
- `E2E_TEST_SETUP.md` — Playwright config, fixtures, base URL
- `TEST_DATA_STRATEGY.md` — factories, fixtures, isolation

## When Invoked
Run during development. CI fails on: unit integration below thresholds, E2E failures, visual regression above tolerance.

## CI Integration (Full)
```yaml
- name: Lint
  run: npm run lint
- name: Unit Tests
  run: npm test -- --coverage --reporter=verbose
  env: { CI: 'true' }
- name: E2E Tests
  run: npm run test:e2e
  env: { CI: 'true', CI_BUILD_ID: '${{ github.run_id }}' }
- name: Upload Coverage
  uses: codecov/codecov-action@v4
  with: { files: 'coverage/*.json' }
```