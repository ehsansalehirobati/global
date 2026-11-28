---
name: threejs-cinematic
description: Three.js cinematic and scroll-driven film-sequence guidance for DeltaDasht product exhibition — studio IBL lighting, motion damping, reduced-motion adaptation, HUD docking.
---

# Three.js Cinematic & Scroll-Driven Sequence Rules

**Scope**: `deltadashtnew/src/components/cinematic/CinematicScene.tsx`, `ProductExhibition.tsx`, `Hero3DCanvas.tsx`, `ThreeMachineViewer.tsx`, any scroll-driven film sequence.

## Lighting & rendering
- Studio-calibrated lighting: `RoomEnvironment` IBL + 3-point key/rim/sunlight rig + soft contact shadows.
- Keep HUD controls docked cleanly at top/bottom edges of the 3D stage; never occlude the central machinery silhouette.
- Reject full-page WebGL scroll-jacking and heavy post-processing bloom shaders (preserve scroll responsiveness, accessibility, software WebGL stability).

## Motion
- `THREE.MathUtils.damp` exponential damping for camera transitions.
- `cubic-bezier(0.16, 1, 0.3, 1)` for UI/motion transitions.
- Detect `prefers-reduced-motion: reduce` and software WebGL renderers; reduce particle counts and adapt frame pacing.

## Subsystem focus presets
- Full Assembly, Turbofan & Nozzles, Bertolini Pump & PTO, Exploded CAD View.
- Wireframe CAD toggle, Zoom, Reset, 360° Orbit.

## Asset integrity
- Only category-authentic DeltaDasht `.glb` assets (Turboliner 2000L, Cyclotiller 300, Mounted Sprayer, Fertilizer Spreader). No `Duck.glb`, `BoxAnimated.glb`, `CesiumMilkTruck.glb`, or unrelated Khronos samples.

## When invoked
Before touching any Three.js or scroll-film component, confirm lighting rig, HUD docking, motion damping, reduced-motion handling, and asset authenticity per this skill.
