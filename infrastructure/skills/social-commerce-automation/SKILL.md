---
name: social-commerce-automation
description: Social automation and marketing workflows — new product publication, image prep, caption/hashtag generation, campaign planning, scheduling, customer follow-up, abandoned cart, post-purchase messaging, review requests, inventory/price notifications. Human approval required; no unauthorized scraping.
---

# Social Commerce Automation

**Scope**: Building safe, human-approved social automation workflows for fashion marketing.

## Activation Conditions
- New product publication workflow
- Social media image/video prep
- Caption/hashtag generation
- Content calendar / scheduling
- Campaign planning
- Abandoned cart / post-purchase messaging
- Review requests
- Win-back campaigns

## Expertise
Marketing Engineer, Automation Engineer, Compliance Officer.

## Mandatory Controls
- Human approval required for ALL public marketing content by default.
- NEVER use unauthorized scraping.
- NEVER share credentials.
- Respect opt-in/unsubscribe/privacy/anti-spam.
- If Meta/Instagram API unavailable → provider-independent workflow with human approval + alternative channels.
- No automated posting without human review.

## Workflow Templates
1. New product → prep images → draft caption → hashtags → human review → schedule → publish
2. Abandoned cart → wait 1h → email → wait 24h → SMS → human review if high value
3. Post-purchase → order shipped → thank you email → wait 7d → review request
4. Win-back → 30d no purchase → personalized email with coupon → human review

## Architecture
- Automation: Activepieces (MIT) / n8n (review) / Windmill / trigger.dev
- Email: Listmonk (AGPL-3.0 avoid) / Mailgun / SendGrid / Postmark
- SMS (Iran): Kavenegar / FarazSMS / Ghasedak
- Social: official platform APIs only (Instagram Graph API etc.)
- Content: AI drafts → human review → publish

## Testing
- All workflows tested with dry-run / sandbox.
- Human approval gate blocks publish until approved.
- Unsubscribe honored immediately.
- Opt-in verified before sending.

## License & Security
- Activepieces: MIT (recommended).
- n8n: Sustainable Use License (review).
- Listmonk: AGPL-3.0 — avoid.
- No production social API calls without explicit authorization.