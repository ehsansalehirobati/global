---
name: ecommerce-customer-support
description: Customer support architecture — live chat, human operator dashboard, knowledge base, RAG, conversation history, human handoff, webhooks, API, deployment, license comparison.
---

# E-Commerce Customer Support

**Scope**: Customer support infrastructure for fashion e-commerce — live chat, agent dashboard, knowledge base, escalation to human operators, analytics.

## Activation Conditions
- Adding live chat widget
- Building support agent dashboard
- Knowledge base setup
- Support conversation history
- Human handoff from AI assistant
- Support analytics dashboard

## Expertise
Backend Engineer, Product Manager.

## Architecture Options (MIT-first)
| Tool | License | Type | Notes |
|---|---|---|---|
| Chatwoot | MIT | Live chat + dashboard | Recommended |
| Dify | MIT | AI agent + RAG | AI assistant backend |
| Flowise | MIT | Visual AI flows | Alternative |
| RAGFlow | MIT | RAG platform | Alternative |

## Capabilities Required
- Live chat widget on storefront
- Human operator dashboard (assign, respond, close)
- Knowledge base (FAQ, policies, product docs)
- Conversation history (searchable)
- AI assistant → human handoff
- Webhooks/API for integration
- Support analytics (volume, CSAT, response time)

## Human Handoff Rules
- AI cannot complete: order changes, refunds, address changes, sensitive actions → handoff.
- Human operator required for disputes, chargebacks, legal.
- Escalation triggers: repeated negative sentiment, explicit "human" request, failed AI attempts.

## Data & Privacy
- Support conversations = PII (name, email, order number).
- Encrypt at rest; delete on request.
- Retention policy (e.g., 90 days).

## Testing
- Chat widget loads without errors.
- Agent can respond to conversation.
- History searchable.
- Handoff logged.
- Data retention / deletion works.

## License & Security
- Chatwoot/Dify/Flowise/RAGFlow: MIT.
- No sensitive data in AI context unless encrypted/consented.