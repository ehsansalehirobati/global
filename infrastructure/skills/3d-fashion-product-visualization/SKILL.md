---
name: 3d-fashion-product-visualization
description: 3D product visualization components — GLB/GLTF loading, product rotation, zoom, lighting, material presentation, camera presets, environment maps, responsive 3D, model optimization, mobile fallback, reduced-motion.
---

# 3D Fashion Product Visualization

**Scope**: Reusable Three.js-based 3D components for fashion product pages — GLB/GLTF loading, rotation, zoom, lighting, fallback for low-power/mobile.

## Activation Conditions
- Adding 3D model viewer to product page
- GLB/GLTF asset integration
- Product rotation / zoom controls
- Mobile 3D fallback
- Performance budget (model size, load time)

## Expertise
Three.js Engineer, Performance Engineer, Accessibility Engineer.

## Component Contract
```typescript
interface Product3DProps {
  glbPath?: string;        // optional GLB asset
  width?: number;          // default 1280
  height?: number;         // default 720
}
```
- Load GLB via `three/examples/jsm/loaders/GLTFLoader.js`.
- Fallback procedural geometry (bronze #A7834a BoxGeometry) on load failure / no path.
- Respect `prefers-reduced-motion` → disable animation loop.
- Responsive sizing; renderer cleanup on unmount.
- Container attribute `data-three-gallery`.

## Controls
- Auto-rotate (slow, optional).
- Orbit/zoom controls.
- Lighting setup (ambient + directional + environment map).
- Material presentation (metallic/roughness).
- Camera presets (product, close-up, lifestyle).

## Performance Budget
- Model under 5MB (ideal < 2MB).
- Load time < 3s on 4G.
- Mobile fallback (image or low-poly) if device class low.
- Lazy load below fold.

## Accessibility
- `prefers-reduced-motion` honored.
- No keyboard traps in 3D canvas.
- Alt text / description for screen readers.
- 3D never mandatory for basic shopping.

## Testing
- GLB load success path.
- Fallback path on missing GLB.
- Reduced motion disables animation.
- Load time measurement.
- Renderer cleanup (no memory leak).

## License & Security
- Three.js/R3F/Drei: MIT.
- Never load unrelated sample models as products.
- GLB assets verified (no embedded scripts).