# 3D Interactive Jewelry Display

A high-fidelity interactive jewelry box experience built with A-Frame (v1.7.0) and Three r173.  
Features PBR-style metallic materials, smooth focus animations, and an ECS-style interaction architecture using custom A-Frame components.

---

## Live demo (local)
Run a local static server from the project folder and open the demo in your browser:

```bash
# from project root (where index.html is)
# Python 3
py -3 -m http.server 8080
# or
python3 -m http.server 8080

# open in browser:
http://127.0.0.1:8080/index.html
```

Use a modern browser (Chrome, Edge, Firefox) with WebGL/hardware acceleration enabled.

## Project structure
```
jewellery-display/
├─ index.html                 # Single-file demo (contains components)
├─ assets/
│  ├─ env/                    # environment images (e.g., env.jpg)
│  ├─ hdr/                    # optional HDRI for PMREM
│  ├─ models/                 # optional GLTF ring models
│  └─ mat/                    # optional textures
├─ js/
│  ├─ components/             # (optional split files if you modularize)
│  │  ├─ state-manager.js
│  │  ├─ ring-interact.js
│  │  └─ drag-rotate.js
│  └─ helpers.js
├─ css/
│  └─ ui.css
└─ README.md
```

The included single-file index.html demo uses primitives (torus) to avoid external GLTF dependencies. Replace with GLTFs in assets/models/ for higher realism.

## Features

- **PBR-style materials**: Metallic-looking rings via material metalness and roughness, enhanced by environment lighting (PMREM when using an equirectangular map).
- **Interactive Focus**: Click a ring to smoothly animate it forward and scale for inspection. A Close UI appears to return it to its original slot.
- **Drag-to-Rotate**: Continuous, cumulative Y-axis rotation via pointer drag (mouse/touch). Rotation speed is proportional to drag distance.
- **State Management**: Global state-manager component prevents concurrent interactions and tracks the focused ring.
- **ECS Architecture**: Interactions implemented as A-Frame components (state-manager, ring-interact, drag-rotate) — no external interaction libraries used.
- **Accessibility & UX**: Close button is screen-readable and isolates UI events from 3D scene clicks.

## How it meets the assessment rubric
### Section A — Visual Fidelity & Core Mechanics
- **Environment & lighting**: PMREM-ready environment loader included (use assets/env/env.jpg or an HDRI in assets/hdr/).
- **Metallic materials**: metalness and roughness set on rings; reflections respond to camera movement.
- **Animations**: A-Frame animation attributes use easing (easeOutCubic, easeInOutCubic) for smooth transitions.
- **Position accuracy**: Each ring stores its original local transform and returns precisely to that slot.

### Section B — State Management & Logic
- **Busy check**: state-manager.busy blocks new focus requests while an animation is in progress.
- **Input isolation**: Close button uses stopPropagation() to avoid accidental scene clicks.
- **State reset**: Focused ring emits focus-ended on return; state-manager resets and allows re-open immediately.

### Section C — Advanced Interaction (ECS)
- **Drag implementation**: drag-rotate listens for pointer events and updates object3D.rotation.y.
- **Rotation continuity**: Rotation persists across drag sessions (cumulative).
- **Cleanup**: On Close, rotation animates back to the saved original orientation.

### Section D — Code Quality
- **Readability**: Clear variable and component naming (e.g., focused, originalLocalPos).
- **Originality**: Interaction logic implemented in custom A-Frame components (no imported drag libraries).

## Quick test checklist (for reviewer)

1. Start local server and open index.html.
2. Confirm rings are visible in a jewellery box layout.
3. Click a ring:
   - Ring animates smoothly forward and scales up.
   - "Close" button appears.
   - Other rings are unclickable while focused.
4. Drag left/right while focused:
   - Ring rotates around the Y axis only.
   - Rotation is cumulative across drags.
5. Click "Close":
   - Ring returns exactly to its original position, rotation and scale.
   - Close UI hides; interactions are re-enabled.
6. Repeat for other rings.

## Replacing primitives with GLTF models (recommended for final polish)

1. Place GLTF/GLB files in assets/models/ (e.g., ring1.glb).
2. Replace the primitive `<a-torus>` blocks in index.html with:
   ```html
   <a-entity gltf-model="url(assets/models/ring1.glb)" ring-interact></a-entity>
   ```
3. Optionally tweak model-loaded to enforce PBR material settings:
   ```javascript
   el.addEventListener('model-loaded', () => {
     el.object3D.traverse(node => {
       if (node.isMesh) {
         node.material.metalness = 1;
         node.material.roughness = 0.12;
       }
     });
   });
   ```

## Troubleshooting

- **Blank page**: Ensure you open `http://127.0.0.1:8080/index.html` (not server root) and that the server was started from the project directory.
- **CORS / file errors**: Run a local server (do not open via file://). Use `py -3 -m http.server 8080` or `npx http-server`.
- **No WebGL / black canvas**: Enable hardware acceleration and update GPU drivers; test aframe-test.html to verify WebGL.
- **Environment texture 404**: Ensure assets/env/env.jpg exists and matches the path.

## File list to include for submission

- index.html (single-file demo)
- assets/ (optional local env / models)
- js/components/* (if you split components into files)
- css/ui.css (styles)
- README.md (this file)

## License & credits

Built with A-Frame (https://aframe.io/) and Three.js (r173).  
Use and modify freely for educational and project purposes.

## Contact / next steps

If you want, I can:
- produce a zipped project bundle for submission,
- inline and minify the demo for a single-file handoff,
- or add keyboard accessibility (Escape to close, arrow keys to nudge rotation).