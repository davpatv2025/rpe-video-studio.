# RPE 3D Toolchain — Integration Notes

Status: evaluated and added to the RPE architecture plan. This document does not claim that any software has been installed or executed.

## Modules

### 1. MapAnything
- Purpose: multi-view / image-based metric 3D reconstruction; estimates scene geometry and camera parameters.
- Upstream: https://github.com/facebookresearch/map-anything
- License: repository Apache-2.0. Check the exact checkpoint license before commercial use. The upstream project publishes both CC-BY-NC and Apache model variants; choose the Apache checkpoint for commercial RPE work.
- Runtime: Python 3.12 environment documented upstream; PyTorch/CUDA setup is hardware-dependent.
- RPE role: reconstruct environments and camera geometry from authorized reference images; export geometry for Blender workflows.

### 2. Blender MCP
- Official Blender Labs MCP: https://www.blender.org/lab/mcp-server/
- Official requirements currently list Blender 5.1+, the Blender add-on, an MCP server and an LLM client.
- RPE role: scene inspection, object/material manipulation, procedural scene building, and export automation.
- Security: MCP execution can run generated Python inside Blender. Use a dedicated project directory, save backups, avoid sensitive files, and review destructive operations. Do not expose the socket/server publicly.
- Note: community integrations named Blender MCP are separate projects; do not confuse them with the official Blender Labs server.

### 3. Hunyuan3D 2.1
- Upstream: https://github.com/tencent-hunyuan/hunyuan3d-2.1
- Purpose: image-to-3D shape generation and PBR texture generation.
- Upstream VRAM guidance: about 10 GB for shape, 21 GB for texture, and 29 GB for combined shape + texture generation.
- Tested upstream stack includes Python 3.10 and PyTorch 2.5.1 + CUDA 12.4. Windows is listed as supported, but compilation and dependency compatibility must be checked on the target PC.
- RPE role: generate props, set dressing, character/environment base meshes; refine and optimize in Blender.
- Cost rule: prefer local execution; do not assume a free hosted GPU exists.

### 4. UniRig
- Upstream: https://github.com/VAST-AI-Research/UniRig
- Purpose: automatic skeleton generation and skinning/rigging for 3D characters.
- License: MIT repository license; verify any model weights and bundled dependencies separately.
- RPE role: prepare generated character meshes for animation, then inspect and correct joints, weights, deformation and facial/hand areas in Blender.
- Research note: upstream announces SkinTokens as a successor; compare both before selecting a production default.

### 5. Poly Haven
- Website: https://polyhaven.com/
- API: https://polyhaven.com/our-api
- Assets: CC0; usable commercially.
- API: free, no API key required for default endpoints; API integrations require a unique User-Agent and a clear “Powered by Poly Haven” credit.
- RPE role: HDRIs, PBR textures, materials and 3D environment assets for Blender.
- Preserve asset metadata and record source IDs/URLs in project manifests for traceability.

## Recommended RPE pipeline

1. Reference images -> MapAnything for geometry/camera reconstruction when useful.
2. Single-image object concept -> Hunyuan3D for base mesh and optional PBR textures.
3. Character mesh -> UniRig for initial skeleton/skin weights; manual QA in Blender.
4. Blender MCP -> orchestrate scene creation, materials, camera, lighting, asset placement and exports.
5. Poly Haven -> source CC0 HDRIs, textures and models; retain provenance metadata.
6. Blender final QA -> topology, normals, UVs, scale, rig deformation, render tests, and export validation.

## Installation and execution policy

- This is an integration plan only. No package, model weights, Blender extension, MCP server or GPU runtime is installed by adding this document.
- Before installation, inspect Windows version, Python versions, Blender version, GPU model, VRAM, NVIDIA driver/CUDA compatibility and available disk space.
- Keep each project in an isolated environment. Avoid mixing Hunyuan3D's Python 3.10 environment with MapAnything's Python 3.12 environment.
- Do not run unreviewed third-party scripts with administrator privileges.
- Keep RPE's operating constraint: $0 MXN, no payment cards, no paid trials. Local compute is preferred; cloud GPU availability must be verified rather than assumed.
