---
name: ai-sales-assistant
description: AI sales assistant for men's fashion — RAG-based product knowledge, size explanation with uncertainty, outfit matching, real inventory check, shipping/returns info, order status after authentication, alternatives, human handoff. Never fabricates stock/price/status.
---

# AI Sales Assistant

**Scope**: Building an AI-powered sales assistant for fashion e-commerce — RAG knowledge base, size recommendation support, inventory-aware responses, human handoff, authorization boundaries.

## Activation Conditions
- Implementing AI chat widget (customer-facing)
- RAG knowledge base setup
- Size explanation (with uncertainty)
- Real-time inventory checks
- Order status lookup (authenticated)
- Human handoff/escalation

## Expertise
AI/ML Engineer, Backend Engineer, UX Designer.

## Capabilities
1. Answer product questions (from RAG knowledge base).
2. Explain size charts (with uncertainty).
3. Recommend sizes (never guarantee fit).
4. Find matching outfits (from inventory).
5. Check real inventory (server-side query).
6. Explain shipping (from policy).
7. Explain returns (from policy).
8. Check order status (after authentication only).
9. Recommend alternatives (in stock).
10. Transfer to human operator.

## Guardrails (Mandatory)
- NEVER invent stock, prices, delivery times, discounts, or order status.
- NEVER allow unrestricted AI access to administrative actions.
- ALWAYS require authorization for sensitive actions (refunds, order changes).
- ALWAYS authenticate before order status access.
- ALWAYS label AI responses as AI-generated (customer-facing).
- NEVER hallucinate policies; ground in knowledge base.

## Architecture
- Frontend: chat widget (per platform policies).
- Backend: LLM service (gapgpt/OpenAI compatible).
- RAG: knowledge base (product docs, policies) → vector DB (optional) or search.
- Inventory: real-time query (backend).
- Auth: session-based before order status.
- Handoff: escalate to Chatwoot/human agent.

## Conversation Flow Example
```
User: "What size should I get for this jacket?"
AI:  "Based on the size chart and your measurements [if provided], I'd recommend [size].
     Note: fit is not guaranteed; please consult our size chart or contact support for confirmation."
```

## Testing
- RAG accuracy (grounded in KB, no hallucination).
- Inventory accuracy (matches real DB).
- Order status requires auth (no leak).
- Guardrail: sensitive action blocked without auth.
- Human handoff triggers correctly.

## License & Security
- Knowledge base content = business docs (no license issue).
- Customer data = PII; encrypt at rest; delete on request.
- No administrative AI access without MFA/authorization.

## Tools (candidates, MIT unless noted)
- Chatwoot (MIT): live chat + human handoff
- Dify (MIT): AI agent / RAG platform
- Flowise (MIT): visual AI workflows
- LangFlow (MIT): agent builder
- RAGFlow (MIT): RAG platform

## Troubleshooting
- AI hallucinating price → enforce tool-calling for inventory/price lookups.
- Order status leaked → add auth middleware to endpoint.