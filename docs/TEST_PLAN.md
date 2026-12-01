# Test Plan

## Automated
1. Unit: lesson IDs unique, step ordering deterministic, catalog filtering and progress math.
2. Unit: completed lessons persist and reopen correctly.
3. UI: onboarding, browse, open lesson, next/back, complete, return home.
4. Localization: Greek and English strings present, layout adapts.

## Manual
- iPhone small/large display and iPad portrait/landscape.
- VoiceOver, reduced motion, Dynamic Type, color contrast.
- Flight mode lesson browsing and saved progress.
- Camera denied/revoked and user-cancelled flows.

## Research gate (future)
AI comparison must report per-category outcomes on diverse human drawings, including confidence and false-positive/negative cases. It must not imply expert-level correctness without evidence.

## CI
Add xcodebuild validation on a macOS runner once project files are present. No passing build is claimed until CI completes successfully.

## Reference comparison
Test identical, disjoint, near-neighbor and blank masks. On device verify orientation, lighting, scale and position using real paper sketches. Do not interpret pixel coverage as drawing skill.

## Alignment and recommendations
Verify translated masks normalize identically; reject blank masks; exclude completed lessons. Additional device validation: scale, aspect ratio, stray marks, shadows, rotation, and lesson recommendation navigation.

## Gallery
Verify persistence and deletion, empty input rejection, camera/studio saves, corrupted file handling, large collections and device backup behavior.

## Illustrated catalog
Verify one nonempty path per lesson step; manually check that each illustration matches both localized instructions.

## Coaching
Test low, mixed, high and invalid correspondence. Human review must check that advice is helpful, nonjudgmental and robust to photographic artifacts before release.

## Photo lessons
Verify blank rejection, invalid dimensions, cumulative edge masks, image orientation and navigation. Review real photographs for background clutter and pedagogical usefulness.

## Foreground isolation
On iOS 17+ test single/multiple subjects, white objects, no subject, mask errors, toggle regeneration and original-image fallback. Compare edge clutter before and after masking.

## Geometry guides
Test blank and malformed input, bounding box placement and four-stage navigation. Verify guide orientation and sensitivity to stray edges on device.

## Personal lessons
Test persistence, resume, completion, deletion, invalid stage counts, corrupt files and relaunch. Check storage failures and large collections on device.

## Premium UI
Check search combined with category filters, empty results, featured lesson navigation, lesson scroll on small screens and accessibility sizes, light/dark contrast and VoiceOver selection.

Check studio toolbar accessibility, stroke width display, drawing and save regression, saved lesson thumbnails and progress, coach readability, and progress totals in both languages.

## Learner preferences
Verify level proximity, category tie-break, completed exclusion, onboarding scrolling, settings changes, relaunch persistence and navigation to lessons.

Verify expanded catalog unique IDs, bilingual steps, all 14 illustration sequences, and visual fidelity of the six new polygonal sketches.

Verify all six advanced lesson path sequences, level 3 preference and readability of construction guides, hatching and face proportions.

## Curriculum
Verify chapter partition and estimated duration, favorite toggle and relaunch, milestone counts excluding unknown IDs, and nested navigation on device.

Verify seven category labels and symbols, specialty lesson illustrations, stable completion/favorite IDs after reclassification, and all category filters.

Verify six project lessons, path count and nonempty paths, and manually review anatomy, perspective and instruction fidelity.

Verify 50 unique lessons, all incremental paths, malformed vector commands, bilingual instructions and manual pedagogical review of all 157 steps.

## Registration and lighting
Verify identity, uniform gray rejection, dark stroke on gray and central pixel rotation. Human benchmark must include known rotations, intentional slant, faint pencil, uneven shadows, paper edges and nonmatching drawings; record latency and false advice with both toggles on/off.

## Coach benchmark
Run CoachBenchmarkTests and retain BENCH logs. Follow COACH_VALIDATION.md for independent human evaluation; do not infer real-world accuracy from synthetic fixtures.

Verify sparse/dense/small masks, legitimate thin strokes, rapid setting changes, navigation during analysis, stale results and device responsiveness. Measure preprocessing separately from registration.

## Release preparation
Verify CI concurrency, manifest plist and inclusion in built app, privacy screen in both languages, actual data flows and backup behavior. Follow RELEASE_CHECKLIST.md before distribution.

Verify AppIcon compilation, opaque 1024px output, Home Screen appearance, onboarding mark, and launch transition on device. Convert SVG to PNG if asset compiler requires it.

## Billing
Verify product discovery, empty/error states, verified entitlements, pending/cancelled purchases, expiry, revocation, refunds, restore and offline behavior in StoreKit sandbox. Verify preview cannot initiate purchases and all lessons remain accessible.

Verify denied/restricted camera, first permission prompt, large HEIC/JPEG import, orientation, camera capture memory and distinct review view identity. Execute DEVICE_QA.md on real hardware.

## Animated lessons
Verify prior strokes remain visible, current stroke reveals over 2.4 seconds, replay resets, rapid navigation cancels prior task, Reduce Motion displays full stroke, and static thumbnails/reference masks remain unchanged.

Verify semantic roles, guide visibility (current guide remains visible), shadow fill after reveal, and unchanged static reference rendering.

Verify graphite preference persistence, replay with texture, stable grain, static reference equivalence and animation frame performance on iPhone/iPad.

Test playback speed 0.5/1/1.5/2, pause/resume, seek, replay, rapid step changes, expanded canvas and Reduce Motion. Check idle task energy and layout on small screens.

Verify shading appears at intended steps, fades with playback, stays within shapes, grade preference persists and static reference output remains unchanged. Review cast shadow and hatch pedagogy on device.

Verify six apple stages, guide toggle, shading, final reference without guide and coaching regression. Re-review instruction fidelity and visual quality.

Verify six stages and guide exclusion for flower and mushroom; review hatch placement and reference comparisons.

Verify six stages and nonempty paths for leaf, tree, cactus and mountain, guide exclusion and coach regression.

Verify animal stage parity, nonempty paths, guide exclusion, anatomy and texture fidelity, and coach regression.

Verify object stage parity, nonempty paths, guide exclusion, perspective and ellipse fidelity, and coach regression.

Verify fundamental stage parity, guide exclusion, shading stage alignment, perspective accuracy and coach regression.

Verify portrait stage parity, nonempty paths, anatomical proportions, guide exclusion and coach regression.

Verify architecture stage parity, nonempty paths, guide exclusion, perspective and coach regression.

Verify full catalog 50 lessons × six stages, nonempty paths, guide exclusion, legacy test compatibility and coach regression.

8A: rebuild and rerun 73 baseline tests; visually verify Home cards, onboarding button, large accessibility text and light appearance on iPhone/iPad. No new unit tests for visual primitives.

8B: verify all five pages, back navigation, language switching, existing preference restoration, completion/reopen, empty recommendation, Dynamic Type and iOS 17 compatibility. Practice goal is informational only.

8C: verify featured recommendation, all-complete fallback, category toggling, search, language, daily goal display, Studio/Review tab routing and accessibility sizes. Rebuild and rerun baseline tests.

8D: verify combined filters, empty results, favorite persistence, collection counts, recommendation fallback and chapter navigation. Build and regression tests pending.

8E: verify stage jumps, replay while playing/paused, Reduce Motion, speed, voice, tools, review dismissal and completion. Check idle playback task termination and tab restoration. Build/regression pending.

8ST: verify lesson preselection after import/correction, standalone review fallback, manual reference changes, invalid photo handling, pause on review, and comparison regression. Real drawing validation remains required.

8Z: verify tool switching, palette, width, eraser, undo/redo, focus exit, save/reload and gallery export on iPhone/iPad. Check compact screens and tab restoration.

8H: verify empty/corrupt states, title search, date order, thumbnail rendering, full-screen dismissal, share sheet and confirmed deletion. Test large galleries and memory. Build pending.

8TH: verify zero/partial/full completion, milestone thresholds, goal persistence, recommendation and settings navigation. Build pending.

8I: regression build and all unit tests; device QA for five tabs, quick actions, navigation back, lesson and studio focus, modal review, iPad layout, Dynamic Type and VoiceOver.
