---
name: ecommerce-search-engineering
description: E-commerce product search infrastructure for men's fashion stores — catalog indexing, Persian language indexing, autocomplete, filters, facets, Meilisearch configuration, SEO, relevance tuning, search analytics.
---

# E-commerce Search Engineering

**Scope**: Product search for men's fashion e-commerce — search engine selection, index schema (product/variant/category/brand), Persian/Arabic language indexing, autocomplete, filters/facets, relevance tuning, search analytics, integration with catalog and product pages.

## Activation Conditions
- Product discovery / search bar implementation
- Filtering by size, color, price, brand, category
- Persian/Arabic product name indexing
- Search result ranking and relevance
- Search autocomplete / typeahead
- Search analytics and zero-result tracking

## Expertise
Principal E-commerce Architect, Search Engineer, Data Engineer, Persian NLP Specialist.

## Engine Comparison

| Engine | License | Commercial Use | Persian Support | Self-hosted | Recommendation |
|--------|---------|----------------|-----------------|-------------|----------------|
| Meilisearch | Apache 2.0 | Yes | Good (tokenizer config) | Yes | **Adopt** |
| Typesense | GPL-3.0 | Restricted | Good | Yes | Reference-only (dev) |
| Elasticsearch | SSPL/Elastic-2.0 | Restricted | Good | Yes | Reference-only |
| Algolia | Proprietary | Paid tiers | Partial | No (SaaS) | Reference-only |

**Selected engine: Meilisearch** (Apache 2.0, self-hosted, good Persian support, fast, lightweight).

## Data Model (Meilisearch index `products`)
```typescript
{
  id: string;              // variant SKU as primary key
  productId: string;
  sku: string;
  name: string;
  nameFa: string;          // Persian name
  brandId: string;
  brandName: string;
  categoryId: string;
  categoryPath: string[];  // breadcrumb
  priceRial: number;       // integer, indexed as numeric
  sizeId: string;
  sizeLabel: string;
  colorId: string;
  colorHex: string;
  images: string[];
  isActive: boolean;
  inventoryAvailable: number;
  rating: number;
  tags: string[];          // occasion, feature, style
  updatedAt: string;
}
```

## Persian Indexing (Meilisearch settings)
- `tokenization`: "default" with custom stop-words
- `stop-words`: Persian common words + numbers
- `synonyms`: ی/ی, ک/ک variants, normalized forms
- `searchableAttributes`: [name, nameFa, brandName, sku, tags]
- `filterableAttributes`: [brandId, categoryId, sizeId, colorId, priceRial, isActive, inventoryAvailable]
- `sortableAttributes`: [priceRial, updatedAt, rating]
- `displayedAttributes`: all (except search weights)
- `rankingRules`: ["exactness", "words", "typo", "proximity", "attribute", "sort"]

## Character Normalization (Pre-index + Pre-query)
- Normalize Arabic ی → Persian ی, ک → Persian ک
- Normalize Persian digits ۰-۹ → Latin 0-9 for numeric filtering
- Normalize zero-width space / non-breaking-space / 半-width → regular space
- Trim and collapse repeated spaces
- Case-fold Latin letters

## Constraints
- Price stored as integer Rial in index (never float).
- Out-of-stock variants indexed but demoted / shown last.
- SKU uniqueness enforced at DB level; search keyed by SKU.
- No real-time inventory sync without DB change stream (use webhook).
- Index rebuilt on publish; incremental on price/stock changes.

## Anti-Patterns
- Client-side filtering only (no server-side index).
- String prices (breaks numeric sort/range).
- Indexing inactive products as active results.
- Zero-result searches without "did you mean" fallback.
- GPL-3.0 (Typesense) in commercial bundle.

## Integration
1. Admin publishes product → webhook → Meilisearch index add/update.
2. Search query → normalize → Meilisearch search → filter by active+inventory → sort/paginate.
3. Autocomplete → prefix search on name/nameFa/sku → limit 10.
4. Analytics → track search_impression, search_click, zero_result.

## Testing
- Unit: Persian normalization, price range filters, SKU uniqueness.
- Integration: index schema matches DB; search returns correct products.
- Browser: search bar on desktop + mobile RTL; filters apply; zero-result state.