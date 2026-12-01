# Artora — Master Plan

Updated: 2026-11-29

## Vision
An original drawing-learning experience on iPhone and iPad. Teach drawing on physical paper, progress from simple shapes to richer projects, then provide accurate, comprehensible optional feedback.

## Constraints
- Do not copy Simply Draw branding, artwork, lessons, screenshots, UI layouts or proprietary content.
- Respect users' privacy, especially children. Obtain explicit camera permission and consent before any cloud image transfer.
- Accessibility (VoiceOver, Dynamic Type, contrast), full Greek and English localization.
- Distinguish measured performance from unvalidated AI claims.

## Product milestones
P0 Foundation: repository documentation, SwiftUI application structure, local sample lessons, basic tests.
P1 Premium onboarding and home: age-neutral learner profile, lesson categories, progress cards, five original UI concepts.
P2 Guided lessons: incremental steps, instructions, lesson completion, offline content.
P3 Camera prototype: capture/import and perspective correction with permission, on-device image handling.
P4 Assessment R&D: reference alignment, shape/proportion metrics, confidence and clear limitations; benchmark against labeled real drawings.
P5 Digital studio: PencilKit canvas and Pencil support.
P6 Personalization: recommended learning paths, accessible UX, optional bilingual audio.
P7 Content engine, subscriptions and release readiness.

## Release gates
- No production claim of reliable grading without human-reviewed benchmark.
- No minor-directed analytics, ads or cloud upload without dedicated privacy review.
- Human-created or licensed lesson assets with provenance.
- Tests, accessibility and device QA before App Store submission.

## Initial acceptance
- App launches to an original localized lesson catalog.
- A user can open a lesson, navigate steps and mark it complete.
- State persists locally; basic unit tests verify lesson progress.

## Content checkpoint
50 built-in lessons authored in code; CI and human visual/pedagogical review remain release gates. Next priorities: assessment benchmark, device QA, accessibility, branding and billing.

## Artora 2.0
Prioritize coherent appearance, replayable stroke demonstrations and reviewed construction-to-shading curriculum. Existing catalog remains provisional.

Graphite teaching renderer prototype: validate appearance and frame performance before curriculum-wide artistic refinement.

Interactive lesson playback: pause/resume, seek, replay, speed preference and expanded canvas implemented pending device QA.

Shading prototype covers sphere, cylinder, cone and crosshatch; expand only after visual review.

Curriculum redesign pilot: apple six stages; 49 remaining lessons require review and redesign.

Nature redesign batch 1: flower and mushroom upgraded; 3/50 curriculum pilots authored.

Nature batch 2: leaf, tree, cactus and mountain upgraded; 7/50 authored.

Animal Academy: seven six-stage lessons authored; 14/50 redesigned.

Object Academy: eight six-stage lessons authored; 22/50 redesigned.

Drawing Fundamentals: eight six-stage lessons authored; 30/50 redesigned.

Portrait Academy: eight six-stage studies authored; 38/50 redesigned.

Architecture Academy: six six-stage studies authored; 44/50 redesigned.

Landscape Academy: six six-stage studies authored; all 50 catalog lessons now redesigned, pending validation.

8A: premium design system foundation and first Home/onboarding adoption. Full screen redesign remains pending.

8B: five-page personalized onboarding, existing learner preference integration and daily practice intention.

8C: premium Home dashboard with featured lesson, journey, quick actions and category artwork.

8D: Academy Explorer with seven collection cards, completion, recommended first three and searchable filtered library.

8E: immersive lesson player, numbered stage navigation, collapsible tools, hidden tab bar and review sheet.

8ST: contextual drawing review with preselected lesson and premium review cards; experimental comparison retained.

8Z: premium studio with native pencil, pen, marker, palette and focus mode.

8H: premium gallery search, date sorting, full-screen viewing and explicit sharing.

8TH: personal progress dashboard with completion, collection progress, milestones and practice intention.

8I: native typed tab navigation and shared navigation surface. All ten GUI implementation cycles recorded; verification pending.
