# Architecture & Technical Decisions

## 1. Module Boundaries
- `lib/app/`: App bootstrap, theme tokens, adaptive navigation shell.
- `lib/coloring_engine/`: Pure Dart/Flutter rendering & geometry engine (zero screen widget dependencies):
  - `svg_artwork.dart`: Immutable `ColoringPageArtwork`, `FillRegion`, `OutlineStroke`, `SvgArtworkParser` & strict validator.
  - `coordinate_mapper.dart`: Explicit 4-space coordinate transforms (`Screen` <-> `Viewport` <-> `FittedArtwork` <-> `SvgViewBox`).
  - `drawing_document.dart`: Mutable `DrawingDocument` (pageId, artworkVersion, regionColors map, brushStrokes list) + JSON serialization.
  - `history_stack.dart`: Bounded command-pattern Undo/Redo stack (`FillRegionCommand`, `AddStrokeCommand`, `ClearAllCommand`, max 100 steps).
  - `coloring_painter.dart`: Layered `CustomPainter` (paper background -> region fills -> brush/eraser strokes -> outline layer on top).
- `lib/features/library/`: Bundled catalog of 30+ original validated SVG pages across 6 themes.
- `lib/features/coloring/`: Studio UI, palette, brush size controls, gesture arbitration (1-finger draw/tap vs 2-finger pan/zoom).
- `lib/features/creations/`: Local JSON + thumbnail storage via `path_provider`, gallery UI.
- `lib/features/export/`: PDF layout engine (`pdf` + `printing`) supporting A4 & US Letter, portrait/landscape, margins, colored & blank modes, and 300 DPI raster/vector rendering.
- `lib/features/parent/`: Parent gate, print/export UI, privacy notice, settings.
- `lib/core/`: Accessibility helpers, error types, local logger (no PII/child data).

## 2. Coordinate Spaces & Hit-Testing
1. **SVG `viewBox` space:** `(0, 0, viewBoxWidth, viewBoxHeight)`.
2. **Fitted artwork space:** `BoxFit.contain` inside the logical canvas size (`scale`, `offsetX`, `offsetY`).
3. **Transformed canvas space:** After `InteractiveViewer` / viewport `Matrix4` (pan + zoom).
4. **Screen space:** Raw pointer `localPosition` on the canvas widget.

**Hit-testing:**
`screenPoint -> Matrix4.inverted(viewportMatrix) -> subtract fittedOffset / fittedScale -> viewBoxPoint`.
Regions are tested in reverse paint order (topmost first) using `Path.contains(viewBoxPoint)`.

## 3. SVG Asset Contract & Validation
- Every page has a unique `id`, `version`, `title`, `theme`, `minAge`, `license`, and `viewBox`.
- `<g id="fills">` contains closed `<path id="...">` elements with unique IDs.
- `<g id="outlines">` contains stroke paths rendered **above** all fills and brush strokes.
- Rejects `<script>`, `<image>`, `<foreignObject>`, external `href`, duplicate region IDs, and unclosed fill paths.

## 4. Dependency Decision Record
| Package | Version | License | Rationale & Notes |
| --- | --- | --- | --- |
| `path_parsing` | `^1.1.0` | MIT | Flutter-maintained SVG `d` path parser to `Path` for exact vector hit-testing and rendering. |
| `xml` | `^7.4.0` | MIT | Pure Dart XML parser for strict SVG structure validation and attribute extraction. |
| `pdf` | `^3.14.0` | Apache-2.0 | Pure Dart PDF document generator supporting exact A4/US Letter dimensions and margins. |
| `printing` | `^6.0.0` | Apache-2.0 | Native print/share sheet integration on Android, iOS, Web, and Desktop. |
| `path_provider` | `^2.1.7` | BSD-3-Clause | Standard Flutter plugin for local app documents directory persistence. |

## 5. Threat & Privacy Model
- Zero network calls, zero analytics SDKs, zero ads, zero child PII collected.
- All drawings remain on-device unless a parent explicitly passes the Parent Gate and invokes OS print/share.
