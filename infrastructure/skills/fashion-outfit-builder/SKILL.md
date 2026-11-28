---
name: fashion-outfit-builder
description: Outfit recommendation architecture — matching products by color compatibility, style, season, inventory availability, price range; never recommend unavailable items.
---

# Fashion Outfit Builder

**Scope**: Curating complete outfit suggestions (top + bottom + shoes + accessories) that are purchasable, style-coherent, and in stock.

## Activation Conditions
- Product page "complete the look"
- Style quiz / inspiration pages
- Personalized recommendations
- Cart cross-sell

## Expertise
Stylist, Merchandiser, Recommendation Engineer.

## Outfit Model
```typescript
// OutfitCombination
{ id, name, slug, description, style, occasion, season, imageUrl, products: OutfitProduct[], priceRange: { minRial, maxRial }, isActive }

// OutfitProduct
{ productId, variantId?, role: 'primary'|'secondary'|'accessory', isRequired, alternatives: productId[] }

// Color compatibility
{ colorId, compatibleColorIds[], avoidColorIds[] }

// Style rules
{ id, name, description, appliesTo, rules[] } // e.g. formal→leather shoes
```

## Mandatory Rule
- NEVER recommend unavailable items as purchasable. Every suggested product must have inventoryAvailable > 0 at suggestion time (cache-safe check) or marked "check stock".

## Workflow
1. Seed product (customer viewed/added item).
2. Match by: style compatibility, color harmony, season, price range ±20%.
3. Filter to in-stock variants.
4. Rank by complementarity score + margin + margin balance.
5. Return outfit with total price + per-item links.
6. Re-verify stock before checkout add.

## Best Practices
- Show "out of stock" variants with notification option.
- Seasonal curation (spring/summer vs autumn/winter).
- Occasion tags (business, casual, wedding, sport).
- Price tiers (budget, mid, premium).

## Anti-Patterns
- Recommending sold-out items without flag.
- Ignoring color harmony.
- Ignoring price coherence.
- Static outfits never updated.

## Testing
- Unit: color compatibility matrix.
- Integration: all returned outfits have available variants.
- E2E: add complete outfit to cart succeeds.

## License & Security
- Styling rules = business logic, no license.
- Recommendations logged for analytics (anonymized).