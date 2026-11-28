---
name: fashion-store-architecture
description: Architecture for men's fashion e-commerce — headless commerce engine selection, data model, services, deployment topology, Persian RTL integration, payment adapter modularity.
---

# Fashion Store Architecture

**Scope**: Selecting and assembling the commerce backend, storefront, data model, and deployment for a men's fashion store.

## Activation Conditions
- Choosing a commerce engine (Medusa vs Vendure vs Saleor vs Payload)
- Designing service boundaries (catalog, inventory, order, payment, shipping)
- Designing the data model (brand, collection, category, product, variant, SKU)
- Deployment topology (monolith vs modular, self-host vs managed)
- Integrating Iranian payment gateways via adapters

## Expertise
Principal E-commerce Architect, Payment Systems Engineer, DevOps.

## Workflow
1. Select ONE primary commerce engine (default: Medusa v2, MIT).
2. Define modules: catalog, pricing, inventory, cart, checkout, order, payment, fulfillment.
3. Design product data model (see fashion-product-catalog skill).
4. Define payment adapter interface (see iranian-payment-gateway-engineering).
5. Define search index (see ecommerce-search-engineering).
6. Define analytics events (see ecommerce-analytics).
7. Plan deployment (Docker, managed DB, CDN).

## Best Practices
- One commerce engine, not multiple.
- Modular payment adapters, never hardcode one gateway.
- Separate read (catalog) and write (order) paths.
- Idempotency on all financial operations.

## Anti-Patterns
- Mixing multiple commerce backends.
- Hardcoding payment provider.
- Client-trusted prices/stock.

## Testing
- Architecture decision records (Architecture/ ADRs).
- Integration tests between modules.

## Troubleshooting
- Engine choice: if CMS-first, consider Payload; if GraphQL-first, Saleor; if TypeScript-first, Medusa/Vendure.

## License & Security
- Medusa/Vendure/Payload: MIT.
- Iranian payment: verify SDK license.
- No secrets in code.