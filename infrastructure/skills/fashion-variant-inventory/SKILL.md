---
name: fashion-variant-inventory
description: Multi-variant inventory management — per-SKU stock, reservations, oversell prevention, warehouse locations, bundles, backorders, low-stock alerts.
---

# Fashion Variant Inventory

**Scope**: Real-time inventory for each product variant (size + color), reservations during checkout, warehouse routing, stock synchronization.

## Activation Conditions
- Cart add / checkout reserve
- Order confirmation release/consume
- Admin inventory management
- Low-stock / out-of-stock handling
- Multi-warehouse fulfillment

## Expertise
Data Engineer, Operations Engineer.

## Inventory Model
```typescript
// InventoryItem (per variant per warehouse)
{ id, variantId, warehouseId, quantityOnHand, quantityReserved, quantityAvailable, reorderPoint, lastCountedAt }

// Reservation (time-boxed hold)
{ id, variantId, quantity, orderId?, cartId?, expiresAt, status: 'active' | 'consumed' | 'released' }

// Warehouse
{ id, name, code, address, isPrimary, isActive }

// StockMovement (audit trail)
{ id, variantId, warehouseId, type: 'receipt' | 'shipment' | 'adjustment' | 'reservation' | 'release', quantity, referenceId, referenceType, userId, createdAt }
```

## Key Rules
- `quantityAvailable = quantityOnHand - quantityReserved`
- Reservation TTL: 10 minutes (cart), 30 minutes (checkout pending)
- On payment success → consume reservation
- On payment fail / timeout → release reservation
- Oversell prevention: DB transaction check `quantityAvailable >= requested`
- Backorder: allow if configured, separate fulfillment queue

## Workflow
1. Cart add → create reservation (TTL 10m), decrement available.
2. Checkout start → extend reservation TTL to 30m.
3. Payment callback success → consume reservation (decrement onHand).
4. Payment fail / timeout → release reservation (increment available).
5. Admin receiving → create receipt movement, increment onHand.
6. Daily cron: release expired reservations.

## Best Practices
- Use DB transactions for reservation create/consume/release.
- Idempotent reservation release (check status).
- Low-stock webhook when available <= reorderPoint.
- Admin audit log for all manual adjustments.

## Anti-Patterns
- Decrement stock on cart add without reservation TTL.
- Trust client-side stock checks.
- No audit trail for adjustments.

## Testing
- Concurrent cart adds for same variant → no oversell.
- Payment timeout → reservation released.
- Duplicate payment callback → idempotent consume.

## License & Security
- No external deps (pure TypeScript/DB).
- Reservation endpoints rate-limited.