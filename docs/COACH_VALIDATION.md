# Drawing Coach validation protocol

Status: synthetic regression suite authored; no measured results yet. Human validation pending.

Synthetic fixtures: asymmetric L shape, missing segment, added segment, rotations -15 to +15 degrees, linear illumination gradient at three stroke contrasts. XCTest logs BENCH lines with baseline and trial coverage, chosen rotation, advice, stroke recall and false ink. These are engineering diagnostics, not artistic grades. Non-degradation under rotation search is a construction invariant, not proof of useful correction.

Human benchmark proposal (not collected): recruit consenting adult volunteers; seven categories, at least 10 independent drawings per category, with matched clean and adverse photographs. Keep all photos from one drawing in the same split. Separate development and held-out evaluation by participant. Do not commit personal images to the public repository. Two independent reviewers label photo usability, missing/extra features and helpfulness of each advice; resolve disagreements and report agreement. Compare fixed threshold vs local contrast and rotation off vs on. Report per-category recall, false advice, abstention, latency p50/p95, sample sizes and uncertainty. Record intentional slant separately from camera rotation.

Provisional release targets, subject to review before evaluation: at least 90% of advice judged helpful or neutral on usable photos; at most 5% materially misleading advice; p95 under 2 seconds on oldest supported test device. Report abstention separately so suppressing all advice cannot count as success. No validated AI or grading claims until held-out results support them.

## 3.6E consistency regression
512 combinations of overall and contour coverage at decision boundaries, plus invalid metrics and strong contour/weak details cases. These are authored tests, not executed results. Human benchmark and device latency remain pending.
