---
name: fashion-size-recommendation
description: Size recommendation system for men's fashion — measurements-based suggestions with uncertainty, never guaranteeing fit, supporting human support escalation.
---

# Fashion Size Recommendation

**Scope**: Recommending garment size based on customer measurements and product-specific size charts, with explicit uncertainty and uncertainty messaging.

## Activation Conditions
- Product page size selector
- Size recommendation modal
- Customer body profile entry
- Escalation to human support

## Expertise
Data Scientist, UX Designer, Merchandiser.

## Customer Measurements (input)
```typescript
{ heightCm, weightKg, chestCm, waistCm, hipCm, shoulderCm, sleeveLengthCm, fitPreference: 'slim'|'regular'|'relaxed' }
```

## Recommendation Output
```typescript
{ recommendedSizeId, confidence: 0-100, uncertaintyExplanation, alternativeSizes[], measurementMatches[], requiresHumanConsultation: boolean }
```

## Mandatory Rules
- NEVER claim a size is guaranteed to fit.
- ALWAYS explain uncertainty and basis.
- ALWAYS offer human support option.
- Never store bare measurement as medical PII beyond need.

## Workflow
1. Customer enters measurements (optional).
2. System compares against product SizeChart per size.
3. Score each size: fit score = weighted measurement overlap × fit preference.
4. Return best size with confidence + explanation.
5. If low confidence or missing measurements → suggest human consultation.
6. Store anonymized preference for future (opt-in).

## Best Practices
- Surface model measurements + height/weight for context.
- Show size chart prominently on product page.
- Allow customer to override recommendation.
- Track recommendation→purchase→return correlation to improve.

## Anti-Patterns
- "Guaranteed fit" claims.
- Hiding uncertainty.
- Requiring measurements as mandatory before purchase.
- Storing precise body data without consent.

## Testing
- Unit: score calculation for edge measurements.
- Integration: recommendation displayed on product page.
- A/B test: recommendation vs no recommendation on return rate.

## License & Security
- No external license.
- Measurements = optional PII; encrypt at rest; delete on request.