---
name: fashion-product-catalog
description: Product data model for men's fashion — brand, collection, category, product, variant, SKU, size, color, material, fit, season, style, stock, images, size chart, specifications, tags, related products, outfits.
---

# Fashion Product Catalog

**Scope**: Defining, validating, and querying the men's fashion product data model. Used for admin CRUD, storefront display, search indexing, recommendations.

## Activation Conditions
- Creating/editing product types
- Defining variant/SKU structure
- Admin product management UI
- Search index schema
- Recommendation engine data

## Expertise
Principal E-commerce Architect, Data Engineer, Merchandiser.

## Data Model
```typescript
// Brand
{ id, name, slug, logoUrl, description, country, isActive }

// Collection
{ id, name, slug, season, year, theme, description, imageUrl, products[], isActive }

// Category (tree)
{ id, parentId, name, slug, description, imageUrl, displayOrder, isActive }

// Product
{ id, brandId, categoryId, name, slug, description, gender, styleTags[], isActive, createdAt, updatedAt }

// ProductVariant (size + color combo)
{ id, productId, sku, sizeId, colorId, priceRial, compareAtRial, costRial, weightGrams, barcode, isActive }

// SKU = unique per variant (enforced DB unique index)

// Size
{ id, label, system, chestCm, waistCm, hipCm, shoulderCm, sleeveCm, lengthCm, fit, displayOrder }

// Color
{ id, name, hex, imageUrl, pantoneCode, displayOrder }

// Material
{ id, name, composition, careInstructions, sustainabilityScore }

// Fit
{ id, name, description, measurementsGuideUrl }

// Season
{ id, name, startMonth, endMonth, year }

// Style
{ id, name, description, keywords[] }

// ProductImage
{ id, variantId, url, altText, sortOrder, isPrimary, type: 'gallery' | 'model' | 'detail' | 'size-chart' }

// SizeChart (per product or category)
{ id, productId?, categoryId?, sizeId, chestCm, waistCm, hipCm, shoulderCm, sleeveCm, lengthCm }

// ProductSpecification
{ id, variantId, key, value, unit, displayOrder }

// Tag
{ id, name, type: 'occasion' | 'feature' | 'technology' | 'fabric' }

// RelatedProduct
{ productId, relatedProductId, type: 'cross-sell' | 'upsell' | 'complete-outfit', displayOrder }

// OutfitCombination
{ id, name, productIds[], style, occasion, season, priceRange, isActive }
```

## Constraints
- One SKU per variant (DB unique index).
- Price in Rial (integer), explicit Toman conversion in display layer.
- Variant inventory independent.
- No duplicate SKUs across variants.
- Product bundles as separate OutfitCombination entity.

## Workflow
1. Admin creates Brand/Collection/Category.
2. Admin creates Product with base info.
3. Admin adds Variants (size × color matrix) → SKUs auto-generated.
4. Admin uploads images per variant + size charts.
5. Admin sets price (Rial) and inventory per variant.
6. On publish → sync to Meilisearch + sitemap.

## Best Practices
- Normalize sizes/colors across catalog for filtering.
- Always include size chart for fitted garments.
- Enrich with material/fabric specs.
- Tag for occasion/style for discovery.

## Anti-Patterns
- Price on product (not variant).
- String SKU without unique index.
- Missing size charts for tailored items.

## Testing
- Unit: SKU uniqueness, price validation, variant inventory sync.
- Integration: Meilisearch index matches DB.

## License & Security
- No license issues (TypeScript types).
- Admin routes RBAC-protected.