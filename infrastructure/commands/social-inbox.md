# Kilo social-inbox

## Description
Read supported conversations (comments, mentions, DMs) where the official API permits, route them,
draft AI replies, and send only after required approval. Uses an embedded inbox service (Chatwoot)
or native adapters.

## Usage
```powershell
# Intended flow (requires running inbox service/adapters + credentials + approvals).
```

## Behavior
1. Aggregate conversations for the workspace/brand across platforms that actually expose messaging
   (never from publish-only platforms).
2. Show contact profile, history, tags, priority, assignee, and response-time context.
3. Classify intent (question / complaint / legal / medical / spam / sales).
4. Draft AI reply; route sensitive conversations to a human immediately.
5. Send only when: messaging scope is granted, approval state is satisfied, and consent/opt-in
   is recorded (WhatsApp especially).

## Guardrails
- `publish ≠ DM`: messaging requires the platform's messaging API + approvals.
- WhatsApp: 24-hour customer-service window; outside it only pre-approved templates.
- No unsolicited bulk messaging, spam, or scraping.
- Every send is audited; tokens never printed.

## Exit Codes
- 0 — inbox read and/or approved replies sent, with real results
- 1 — service/auth error
- 2 — blocked (missing messaging scope/approval/credentials)
