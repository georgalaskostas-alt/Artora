# Architecture (proposed)

- **UI:** SwiftUI, iOS/iPadOS.
- **Domain:** Lesson, LessonStep, LessonProgress, LearnerSettings; testable pure business rules.
- **Persistence:** SwiftData when minimum deployment target is finalized; prototype can use local lightweight storage.
- **Drawing:** PencilKit in a later milestone.
- **Capture:** AVFoundation/PhotosPicker, permissions and user control.
- **Vision:** Apple Vision/Core Image for on-device preprocessing, followed by evaluated comparison models.
- **AI:** Core ML if quality and device performance permit; opt-in remote inference later, never as implicit default.
- **Localization:** String Catalog (.xcstrings) for Greek/English.
- **Billing:** StoreKit 2 only after education value and trial flows are validated.
- **Security:** No secrets in repo, no silent recording, no unconsented uploads.

Proposed module boundaries:
App -> Presentation -> Domain <- Infrastructure.

Architecture decisions are provisional until a real Xcode build and device validation are completed.

Teaching renderer: semantic stroke roles are presentation-only; static reference masks retain legacy rendering.

GraphiteRenderer layers strokes and deterministic paper grain only in teaching mode; reference rendering is unaffected.

LessonPlayback provides bounded elapsed-time progression; LessonView owns playback state and cancellable view task.

ShadingRenderer adds teaching-only gradient and hatch layers; pencil grades are illustrative opacity presets, not physical graphite simulation.

Apple pilot excludes construction guides from finished static references; revised reference requires coach regression validation.

Flower and mushroom use six vector stages and omit initial construction guides in finished static references.

NatureIllustrations overrides four legacy vector lessons by stable ID; guides excluded from finished static references.

AnimalIllustrations overrides seven legacy lessons by stable ID, with guide exclusion in finished references.

ObjectIllustrations overrides eight legacy lessons by stable ID; initial guides excluded from finished references.

FundamentalIllustrations overrides eight lessons. Guide roles include sphere shadow boundary; shading renderer stage indices remapped.

PortraitIllustrations overrides eight stable IDs; initial construction guides excluded from final references.

ArchitectureIllustrations overrides six stable lesson IDs with construction guide exclusion.

LandscapeIllustrations overrides six stable lesson IDs with construction guide exclusion.

ArtoraTheme centralizes light palette, semantic typography, spacing and radii; ArtoraCardModifier, ArtoraPrimaryButtonStyle and ArtoraSectionHeading are reusable SwiftUI primitives. Existing forced light appearance retained until full adaptive palette migration.

PremiumOnboardingView uses existing language/level/interest persistence and artora.practiceMinutes (5/15/30). Recommendations reuse LearnerPlan; no reminder or duration-based ranking implemented.

HomeView uses existing LearnerPlan and progress store; AcademyRoot owns selectedTab and routes quick actions to existing Studio and Review tabs without duplicate stacks.

Academy Explorer reuses ProgressStore favorites and completion, LearnerPlan and CurriculumView. Category, difficulty, favorite and title filters compose locally.

LessonView reuses playback and rendering; playback task keyed by playing and exits when paused or complete. Review sheet uses existing PhotoReviewView; reference selection remains manual.

PhotoReviewView passes optional initialLessonID into ReferenceComparisonView state initializer. Final-stage reference remains explicit; no stage-specific assessment. Lesson playback and narration pause when opening review.

Studio retains one editable PKDrawing and existing JPEG gallery export. Focus mode hides secondary controls and tab bar. Load once per view instance.

Gallery uses existing local JPEG records unchanged. ImageIO creates 480px thumbnails off the main actor; original JPEG remains in memory in GalleryStore. ShareLink is user initiated.

ProgressDashboardView derives counts from existing catalog and ProgressStore. Daily goal is AppStorage preference only; no time tracking or historical data fabricated.

AcademyRoot uses typed tab selection; native TabView/NavigationStack retained. Light appearance remains intentional until adaptive palette validated.
