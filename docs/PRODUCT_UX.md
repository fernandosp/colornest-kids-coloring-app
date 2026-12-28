# Product & UX Foundation — ColorNest (Kids Coloring App)

## 1. Audience & Principles
- **Primary user:** Children aged 3–8 years old. Touch-first, large tap targets (>= 56 dp for child tools), zero reading required for core coloring, warm & calm visual identity, zero dark patterns, zero ads/tracking.
- **Secondary user / operator:** Parent or caregiver. Controls printing, PDF/image export, and app settings behind a clear **Parent Gate**.
- **Offline-first:** All starter coloring pages and saved artwork work 100% offline with no account.

## 2. Primary User Journeys
1. **Child colors a page:** Open app -> tap a theme tile (or recent page) -> tap a page -> tap colors & tap regions to fill, or switch to Brush/Eraser -> Undo/Redo freely -> Zoom/Pan with two fingers -> Auto-saved locally & accessible in "My Creations".
2. **Child resumes artwork:** Open "My Creations" -> tap saved thumbnail -> continue coloring from exact saved state.
3. **Parent prints/exports:** Tap Parent icon -> pass Parent Gate (hold 2s or solve simple adult math prompt) -> choose any saved creation or blank starter page -> select Paper Size (A4 or US Letter), Orientation (Auto/Portrait/Landscape), and Mode (Colored or Blank Outline) -> Print or Export PDF/PNG.

## 3. Screen Inventory
1. **Home / Library (`LibraryScreen`):** Theme cards (Animals, Dinosaurs, Vehicles, Ocean, Space, Nature), quick access to "My Creations", and discreet Parent button.
2. **Theme Listing (`ThemePagesScreen`):** Grid of page thumbnails with clear visual previews and age-friendly navigation.
3. **Coloring Studio (`ColoringScreen`):**
   - Phone: Canvas center, compact top bar (Back, Undo, Redo, Reset, Zoom reset), bottom tool & color tray.
   - Tablet: Side rail for tools (Fill, Brush + size, Eraser + size, Undo/Redo, Reset) and generous color swatches alongside the canvas.
4. **My Creations (`CreationsScreen`):** Grid of locally saved drawings with reopen and parent-gated delete.
5. **Parent Area (`ParentGateDialog` + `ParentHubScreen`):** Print/Export studio (A4 & US Letter, Colored vs. Blank, Print & Save PDF), App Settings (default paper size), Privacy Notice (100% local, zero data collection).

## 4. Design Tokens
- **Palette:** Warm cream paper `#FFFDF7`, soft sky `#EBF5FF`, primary coral `#FF6B5B`, sunny yellow `#FFD166`, mint `#06D6A0`, deep slate ink `#1E293B`.
- **Radii:** 20–24 dp for cards, 16 dp for tool buttons, pill/circle for color swatches.
- **States:** Explicit loading, empty ("Tap a picture to start coloring!"), error (corrupt save fallback), and offline-ready indicators without technical jargon.

## 5. MVP Acceptance Criteria
- Child can open app without login, pick any of 30+ bundled pages, tap-to-fill, draw with brush/eraser, undo/redo, zoom/pan without accidental marks, and save/reopen locally.
- Parent can pass Parent Gate and print/export both colored artwork and blank outline pages to A4 and US Letter with zero clipping.
