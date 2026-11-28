# BROWSER PROFILE SECURITY REPORT — Profile Isolation & Secrets Handling (Phase 12.5)

**Mission**: Phase 12.5 — Priority 4: Secure authenticated browser automation + profile security
**Date**: 2026-11-26
**Status**: DESIGN COMPLETE — Security rules and profile isolation patterns defined

## Security Design Principles

| Principle | Detail |
|-----------|--------|
| **Never collect passwords** | Agent-side password extraction explicitly forbidden; user must enter credentials directly in browser. |
| **Never export session secrets** | Browser passwords, tokens, cookies never extracted to model context, logs, documentation, or plain-text files. |
| **Never bypass MFA/CAPTCHA** | Security controls must not be bypassed; MFA/CAPTCHA challenges handled through user interaction only. |
| **Explicit approval for sensitive actions** | Payments, purchases, publishing, sending messages, deleting data, DNS changes, security setting changes require user approval. |
| **Profile isolation** | Separate Chromium profiles per account/project; no cross-contamination of cookies/session state. |
| **Profile persistence** | User decides profile retention; agent never auto-deletes user data. |
| **Profile paths never in logs** | Profile directories excluded from any logs or documentation leaving the machine. |

## Browser Account Profiles — Security Rules (browser-account-profiles skill)

1. **Unique profile per project/account**: Never share profile between projects — cross-contamination risk.
2. **No credential persistence on agent side**: Agent never stores passwords/tokens from profiles.
3. **User-managed profile cleanup**: Profile directories persist; user decides whether to keep/delete.
4. **Profile switching via explicit commands only**: `bsk tab borrow <tab-id>` / `bsk session start --profile <id>` if supported.
5. **Never merge session state across profiles**: Each profile maintains independent auth state.

## Authenticated Browser Automation — Security Rules (authenticated-browser-automation skill)

1. **User enters credentials directly**: Agent never types passwords; user interacts in browser UI.
2. **MFA/CAPTCHA through user interaction only**: Agent observes but does not automate bypass.
3. **Post-login verification only**: Check auth state via DOM/identity — never extract tokens/cookies for agent use.
4. **Explicit approval before sensitive actions**: Payments, publishing, sending messages, deleting data require user approval.
5. **No agent-side credential persistence**: No agent-side storage of any credentials, tokens, or session state.

## Session Management Security (browser-session-management skill)

1. **Always close sessions**: `bsk close` when done — even on error.
2. **Never delete daemon.lock**: Lock means daemon correctly running; never restart as "fix".
3. **Return borrowed tabs**: `bsk tab return <tab-id>`; never keep user tabs beyond task scope.
4. **Dialog handling via proper channels**: `bsk dialog` for native dialogs; never blindly repeat write on timeout.
5. **Timeout/resume protocol**: On `dialog_pending` / `effect_state: "unknown"` → `bsk sync` → inspect → resume; never blind repeat.

## Tooling Security

| Tool | Security Safeguard |
|------|-------------------|
| BrowserSkill (`bsk`) | Extension per-profile; daemon IPC; `--headless=new` mandatory for MV3 extensions |
| Playwright MCP | Local npx; no remote service unless explicitly configured; system Chrome only |
| computer-use MCP | Visible desktop; user approval required for all actions |

## Output Sanitization

- **Screenshots**: May contain UI elements; review before publication. Never include raw passwords/tokens.
- **Reports**: All secrets/credentials/tokens filtered/redacted before writing to documentation.
- **Logs**: Agent-side credential entries explicitly omitted from all logs.

## Conclusion

Full security design documented. All rules enforce user-protected credential handling, profile isolation, and explicit approval for sensitive actions. No raw passwords collected, exported, or persisted. Design ready for execution once BrowserSkill extension installed and authenticated flows executed.