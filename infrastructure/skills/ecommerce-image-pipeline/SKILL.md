---
name: ecommerce-image-pipeline
description: Image processing pipeline — resizing, background removal, upscaling, compression, CDN delivery, WebP conversion, batch processing, asset metadata, cost tracking.
---

# E-Commerce Image Pipeline

**Scope**: Reliable image processing for fashion product assets — from raw upload to CDN-ready delivery.

## Activation Conditions
- Product image upload handling
- Background removal / replacement
- WebP / AVIF conversion + responsive srcset
- Image optimization for mobile (LCP)
- CDN delivery with cache headers
- Batch processing
- Asset metadata tracking

## Expertise
Backend Engineer, DevOps.

## Pipeline
1. Upload → validate (MIME, size, dimensions)
2. Store original (immutable)
3. Generate variants: thumbnail, web, hero, social (WebP + JPEG fallback)
4. Background removal (rembg) where configured
5. Upload variants to CDN with cache headers
6. Record asset metadata (dimensions, format, size, CDN URL)

## Processing (Sharp)
- `sharp().resize().webp({ quality: 80 })`
- `sharp().resize().jpeg({ quality: 85, progressive: true })`
- Metadata: width, height, format, size, md5 hash

## CDN Rules
- Long cache headers for immutable asset URLs.
- Signed URLs for private/pre-upload assets.
- WebP preferred, JPEG/PNG fallback.
- Responsive images via `srcset`.

## Testing
- Output format/dimensions match spec.
- No image corruption (decompress test).
- Cache headers present.
- Background removal preserves subject.

## License & Security
- Sharp: Apache-2.0.
- rembg: MIT.
- imgproxy: MIT.
- No customer data in image metadata beyond necessary.