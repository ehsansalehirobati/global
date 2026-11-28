---
name: product-photography-studio
description: AI product photography pipeline — provider-independent image generation, white background, lifestyle, editorial, close-ups, banners, social formats, resizing, background removal, upscaling, compression, batch processing, cost estimation, job retries.
---

# Product Photography Studio

**Scope**: Building an AI-powered product photography pipeline for fashion product images and creative assets.

## Activation Conditions
- Product image generation (white background, lifestyle, editorial)
- Background removal / replacement
- Image upscaling / enhancement
- Resizing for social + web formats
- Batch processing of 100+ images/day
- Cost estimation per job
- Job retry on failure

## Expertise
AI/ML Engineer, Backend Engineer, DevOps.

## Pipeline Stages
1. Input: raw product photo(s)
2. Background removal (rembg / Sharp)
3. Enhancement / upscaling (Sharp)
4. Resize to required formats (web, social, banner)
5. Asset metadata (alt text, dimensions, format)
6. Output: CDN + asset registry

## Provider-Independent Interface
```typescript
export interface ImageProvider {
  generateImage(prompt, options): Promise<ImageResult>;
  removeBackground(image): Promise<ImageResult>;
  upscale(image, factor): Promise<ImageResult>;
  costEstimate(options): Promise<number>;
}
```
- gapgpt qwen-image-2.1 (API) for generation.
- rembg + Sharp (local) for processing.
- imgproxy for CDN optimization.

## Constraints
- Preserve original product identity (no fabricated colors/fit/details).
- NEVER fabricate product details via AI (color, size, material).
- Test with actual authorized credentials only.
- No production API calls without explicit authorization.
- Not every provider available in all regions.

## Batch Processing
- Target: 100+ images/day where provider limits allow.
- Job retries with exponential backoff.
- Cost estimation before job start.
- Fail-safe: continue processing remaining items on partial failure.

## Testing
- Mock provider for unit tests.
- Sandbox API with small batch.
- Output validation (dimensions, format, no corruption).

## License & Security
- ComfyUI: GPL-3.0 — never deploy, dev-only local asset generation.
- InvokeAI/rembg/Sharp: MIT/Apache.
- No customer PII in image prompts.
- Product images handled per privacy policy.