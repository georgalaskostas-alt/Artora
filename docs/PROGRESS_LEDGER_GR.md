# Artora — Ημερολόγιο προόδου

Τελευταία ενημέρωση: 29/11/2026

## Ολοκληρώθηκαν
- Δημιουργήθηκαν README, Master Plan, αρχιτεκτονική, πίνακας χαρακτηριστικών και σχέδιο δοκιμών στο main.
- Δημιουργήθηκε branch feature/ios-foundation.
- Προστέθηκε αρχική δομή SwiftUI: home, φίλτρα μαθημάτων, δίγλωσσες οδηγίες και αποθήκευση προόδου.
- Προστέθηκαν 4 πρωτότυπα δείγματα μαθημάτων, unit tests και GitHub Actions CI.
- Χρήση XcodeGen για αναπαραγώγιμο Xcode project.

## Έλεγχοι
- Προηγούμενο CI build/test επιτυχές (46182626837). Νέο CI και φυσική συσκευή εκκρεμούν.
- 50 μαθήματα με πρωτότυπα διανυσματικά στάδια, εκκρεμεί οπτική/παιδαγωγική αξιολόγηση.

## Επόμενα βήματα
1. CI και διόρθωση προβλημάτων.
2. Παιδαγωγική και οπτική αξιολόγηση των 50 μαθημάτων.
3. Accessibility, localization και UI tests.
4. Benchmark Drawing Coach, App Icon, StoreKit και device QA.

## Κανόνας
Πριν από κάθε ανάπτυξη διαβάζουμε MASTER_PLAN, ARCHITECTURE, FEATURE_MATRIX, TEST_PLAN και PROGRESS_LEDGER_GR. Κάθε αλλαγή συνοδεύεται από ενημέρωση ημερολογίου, tests και αποτίμηση αποτυχιών.

## Δεύτερος κύκλος — 25/11/2026
- Προστέθηκαν πρωτότυπα διανυσματικά στάδια για τα 4 μαθήματα, onboarding, tabs, PencilKit studio με τοπική αποθήκευση, εισαγωγή φωτογραφίας/κάμερα και πειραματική διόρθωση προοπτικής μέσω Vision.
- Επιλέχθηκε ενιαία αισθητική paper/ink αντί πέντε επιλογών, κατόπιν αιτήματος για αυτόνομη συνέχεια.
- Εκκρεμούν πραγματικό build, δοκιμές συσκευής, έλεγχος άδειας κάμερας, ποιοτική αξιολόγηση ανίχνευσης και πλήρης AI αξιολόγηση. Δεν υπάρχει ακόμη εμπορική έκδοση.

## Τρίτος κύκλος
- CI success στο προηγούμενο commit 89b1246 (run 45642238180).
- Προστέθηκαν τοπικές μετρήσεις σκοτεινών pixels και έκτασης, τρία unit tests και φωνητική ανάγνωση οδηγιών GR/EN. Δεν πρόκειται για εκπαιδευμένο AI ή βαθμολόγηση.
- Νέος κώδικας αναμένει CI και πραγματικές δοκιμές.

## Τέταρτος κύκλος
- Προστέθηκε σύγκριση δυαδικών μασκών με ανοχή απόστασης, χάρτης αποκλίσεων και επιλογή προτύπου μαθήματος. Τρία νέα tests για ταύτιση, αποκλίσεις και κενή εικόνα.
- Δεν υπάρχει αυτόματη ευθυγράμμιση, ούτε επικυρωμένη AI αξιολόγηση. Αναμένεται CI.

## Πέμπτος κύκλος — 26/11/2026
- CI success στο f72400d (run 45648061570).
- Προστέθηκε κανονικοποίηση θέσης και ενιαίας κλίμακας με διατήρηση αναλογιών, όχι περιστροφής. Ευαίσθητη σε σκιές και εξωτερικές γραμμές.
- Προστέθηκε πρόταση επόμενου μαθήματος με βάση ολοκληρώσεις, δυσκολία και επιλεγμένη κατηγορία. Τρία νέα unit tests. Νέο CI εκκρεμεί.

## Έκτος κύκλος — 26/11/2026
- Προστέθηκε συλλογή έργων με τοπική αποθήκευση JPEG, ημερομηνία, προβολή και διαγραφή, από φωτογραφίες και PencilKit. Δύο νέα tests αποθήκευσης/διαγραφής και κενών δεδομένων. Νέο CI εκκρεμεί.
- Η συλλογή δεν συγχρονίζεται με server. Τα αρχεία Documents ενδέχεται να περιλαμβάνονται στο backup της συσκευής. Απαιτείται έλεγχος μνήμης σε μεγάλες συλλογές.

## Έβδομος κύκλος — 26/11/2026
- Προστέθηκαν τέσσερα πρωτότυπα μαθήματα (βουνό, ψάρι, σπίτι, κύβος), με 12 δίγλωσσα βήματα και αντίστοιχες διανυσματικές διαδρομές. Σύνολο 8 μαθημάτων. Νέο test αντιστοίχισης βημάτων/εικονογράφησης.
- CI προηγούμενου κύκλου σε αναμονή κατά τον έλεγχο. Εκκρεμεί επιβεβαίωση νέου build και παιδαγωγική/οπτική αξιολόγηση.

## Όγδοος κύκλος — 26/11/2026
- CI success στο 96cf6f6 (run 45885578547).
- Προστέθηκε πειραματικός βοηθός με κανόνες αντιστοίχισης, δίγλωσσες διορθωτικές οδηγίες, φωνητική ανάγνωση και τέσσερα unit tests. Χαμηλή αντιστοίχιση οδηγεί σε σύσταση επαναληπτικής φωτογράφισης, όχι αρνητική βαθμολογία.
- Τα thresholds είναι μη επικυρωμένες ευρετικές, όχι εκπαιδευμένο AI. Εκκρεμεί CI και αξιολόγηση με πραγματικά σχέδια.

## Ένατος κύκλος — 27/11/2026
- CI success στο d941dd1 (run 45893879313).
- Προστέθηκε πειραματική παραγωγή τριών σταδίων από φωτογραφία με Sobel gradients, κατώφλια έντασης, δίγλωσσες οδηγίες και φωνή. Τρία νέα tests. Δεν αναγνωρίζει αντικείμενα ούτε απομονώνει φόντο. Δεν αποθηκεύει μόνιμα παραγόμενα μαθήματα. Νέο CI εκκρεμεί.

## Δέκατος κύκλος — 27/11/2026
- CI success στο 246f207 (run 45964113140).
- Προστέθηκε προαιρετική απομόνωση προσκηνίου μέσω VNGenerateForegroundInstanceMaskRequest και Core Image, με fallback στην αρχική εικόνα και σαφή ένδειξη. Χρησιμοποιούνται όλα τα εντοπισμένα αντικείμενα, όχι επιλογή ενός. Εκκρεμεί CI και πραγματική δοκιμή Vision σε συσκευή. Δεν προστέθηκαν νέα αυτοματοποιημένα tests στον κύκλο αυτό.

## Ενδέκατος κύκλος — 27/11/2026
- Προστέθηκε βοηθητικό γεωμετρικό στάδιο από bounding box ακμών και κεντρικές διακεκομμένες γραμμές, πριν από τα τρία στάδια λεπτομέρειας. Τρία νέα unit tests. Δεν ανιχνεύει πραγματικούς άξονες συμμετρίας ή κατηγορίες σχημάτων. Η αποθήκευση μαθημάτων εκκρεμεί. CI προηγούμενου κύκλου σε εξέλιξη κατά τον έλεγχο.

## Δωδέκατος κύκλος — 28/11/2026
- CI success στο b5ff693 (run 46065640979).
- Προστέθηκε τοπική αποθήκευση τεσσάρων PNG σταδίων, τίτλου, τελευταίου βήματος και ολοκλήρωσης, προσωπική βιβλιοθήκη στην Πρόοδο, επανάνοιγμα και διαγραφή. Δύο νέα tests. Η πρόοδος μετά την αρχική αποθήκευση ενημερώνεται μέσα από την προσωπική βιβλιοθήκη. Δεν υπάρχει cloud sync. Απαιτείται έλεγχος μεγάλων συλλογών και κατεστραμμένων αρχείων. Νέο CI εκκρεμεί.

## Δέκατος τρίτος κύκλος — 28/11/2026
- CI failure στο 944826b (run 46159545679): shadowing του error σε catch στο PersonalAcademyView. Διορθώθηκε με storageError (24fd0bd).
- Ανασχεδιασμός Home με featured lesson, αναζήτηση και προσβάσιμη επιλογή κατηγορίας. Lesson player με μεγαλύτερη εικονογράφηση, scroll και δείκτες βημάτων. Επιλέχθηκε η υπάρχουσα paper/ink αισθητική. Νέο CI και οπτικός έλεγχος εκκρεμούν. Δεν προστέθηκαν νέα tests.

## Δέκατος τέταρτος κύκλος — 28/11/2026
- Ανασχεδιασμός Studio (πάχος, accessibility εργαλείων, καμβάς), προσωπικής βιβλιοθήκης (thumbnails και πρόοδος), Coach (κάρτες συμβουλών), Progress (σύνολο ολοκληρώσεων). Προηγούμενο CI 46168530138 σε εξέλιξη κατά τον έλεγχο. Νέο CI και device QA εκκρεμούν. Δεν προστέθηκαν tests.

## Δέκατος πέμπτος κύκλος — 28/11/2026
- CI success στο c1042e3 (run 46168671043). Προστέθηκε Learning Academy με διαδρομές ανά επίπεδο, προτιμήσεις ενδιαφέροντος/εμπειρίας στο onboarding και στις ρυθμίσεις, τοπική αποθήκευση AppStorage και εξατομικευμένη πρόταση Home. Τρία νέα unit tests. Δεν συλλέγεται ηλικία ή προσωπικό αναγνωριστικό. Η κατάταξη είναι κανόνας προτίμησης, όχι AI. Νέο CI και device QA εκκρεμούν.

## Δέκατος έκτος κύκλος — 28/11/2026
- CI success στο b94206a (46174557759). Προστέθηκαν έξι μαθήματα (δέντρο, ιστιοπλοϊκό, πεταλούδα, δρόμος σε προοπτική, χαρταετός, κάκτος), 18 δίγλωσσα βήματα και αντίστοιχες πολυγραμμικές εικονογραφήσεις. Σύνολο 14 μαθήματα, 44 βήματα. Δύο νέα tests. Στόχος 50 εκκρεμεί. Νέο CI και παιδαγωγική αξιολόγηση εκκρεμούν.

## Δέκατος έβδομος κύκλος — 28/11/2026
- CI success στο eb4bace (46177169231). Έξι νέα μαθήματα: σφαίρα, πρόσωπο, μάτι, κύλινδρος, αψίδα, λίμνη. 23 νέα βήματα, σύνολο 20 μαθήματα και 67 βήματα. Τρίτο επίπεδο εμπειρίας και δύο νέα tests. Σκίαση με γραμμές, όχι φωτορεαλισμός. Εκκρεμεί CI και παιδαγωγική αξιολόγηση.

## Δέκατος όγδοος κύκλος — 29/11/2026
- CI success στο edf9b9c (46182626837). Προστέθηκαν κεφάλαια ανά υπάρχουσα κατηγορία, εκτιμώμενη συνολική διάρκεια, πρόοδος κεφαλαίου, τοπικά αγαπημένα και επιτεύγματα 1/5/10/20/50 ολοκληρώσεων. Τρία νέα tests. Δεν προστέθηκαν νέα μαθήματα ή κατηγορίες στον κύκλο αυτό. Νέο CI και device QA εκκρεμούν.

## Δέκατος ένατος κύκλος — 29/11/2026
- Προστέθηκαν έξι μαθήματα (μύτη, χείλη, πύργος, γέφυρα, ακτή, καταρράκτης), 18 βήματα, τρεις κατηγορίες και δύο tests. Αναταξινόμηση τεσσάρων παλιών μαθημάτων χωρίς αλλαγή ID. Σύνολο 26 μαθήματα, 85 βήματα, 7 κατηγορίες. CI προηγούμενου κύκλου 46262211641 σε εξέλιξη κατά τον έλεγχο. Νέο CI και παιδαγωγική αξιολόγηση εκκρεμούν.

## Εικοστός κύκλος — 29/11/2026
- Έξι νέα μαθήματα (παλάμη, φιγούρα, πουλί, αυτοκίνητο, δωμάτιο, κοιλάδα), 18 δίγλωσσα βήματα και δύο tests. Σύνολο 32 μαθήματα, 103 βήματα. Προηγούμενο CI 46262352115 queued κατά τον έλεγχο. Νέο CI και οπτική αξιολόγηση εκκρεμούν.

## Εικοστός πρώτος κύκλος — 29/11/2026
- Προστέθηκαν 18 μαθήματα, 54 δίγλωσσα βήματα, διανυσματικές καμπύλες/ελλείψεις και τρία tests. Σύνολο 50 μαθήματα, 157 βήματα, 44 γραμμένα tests. Προηγούμενο CI 46262478412 queued κατά τον έλεγχο. Νέο CI και παιδαγωγική αξιολόγηση εκκρεμούν. Ο αριθμητικός στόχος περιεχομένου επιτεύχθηκε στον κώδικα, όχι η πιστοποίηση ποιότητας.

## Εικοστός δεύτερος κύκλος — 29/11/2026
- Προαιρετική αναζήτηση περιστροφής ±15° ανά 5°, επιλογή βάσει ελάχιστης αμφίδρομης κάλυψης με όριο βελτίωσης 0.02. Τοπικό κατώφλι αντίθεσης με integral image και δυνατότητα απενεργοποίησης. Τέσσερα νέα synthetic tests. CI 46262666936 queued κατά τον έλεγχο. Δεν αποτελεί επικυρωμένο AI, μπορεί να αποκρύψει πραγματικές αποκλίσεις περιστροφής ή να χάσει αχνές γραμμές. Εκκρεμεί benchmark πραγματικών σχεδίων και μέτρηση χρόνου στη συσκευή.

## Εικοστός τρίτος κύκλος — 29/11/2026
- Προστέθηκαν τρία benchmark tests με 13 συνθετικά σενάρια (7 περιστροφές, 3 παραλλαγές σχήματος, 3 αντιθέσεις φωτισμού), καταγραφή BENCH και πρωτόκολλο ανθρώπινης αξιολόγησης COACH_VALIDATION.md. CI 46262786778 queued κατά τον έλεγχο. Δεν υπάρχουν ακόμη μετρημένα αποτελέσματα ή ανθρώπινο dataset. Επόμενο: επιβεβαίωση CI, performance και quality gating.

## Εικοστός τέταρτος κύκλος — 29/11/2026
- Quality gate για αραιές, πυκνές και μικρής έκτασης μάσκες. Registration σε detached task, ένδειξη επεξεργασίας και generation token για απόρριψη παλιών αποτελεσμάτων. Η προετοιμασία UIImage παραμένει στο main actor και οι παλιές εργασίες δεν ακυρώνονται υπολογιστικά. Δύο νέα tests. CI 46262898694 queued. Τα όρια είναι πειραματικά, όχι έλεγχος θολότητας ή πιστοποίηση ποιότητας.

## Εικοστός πέμπτος κύκλος — 29/11/2026
- Τα πέντε τελευταία CI runs ήταν queued (νεότερο 46262998279). Προστέθηκε concurrency cancellation για μελλοντικά superseded runs και timeout 40 λεπτών. Προστέθηκαν draft privacy manifest (UserDefaults CA92.1), δίγλωσση ενημέρωση απορρήτου και RELEASE_CHECKLIST.md. Δεν αποτελεί πλήρη privacy audit. Δεν ενεργοποιήθηκαν συνδρομές ή υποβολή App Store. Δεν προστέθηκαν unit tests. Εκκρεμεί επιβεβαίωση CI και packaging manifest.

## Εικοστός έκτος κύκλος — 29/11/2026
- Πρωτότυπο μονόγραμμα A σε πράσινο/υπόλευκο/χρυσό, SVG master, AppIcon asset και SwiftUI BrandMark στο onboarding. Display name Artora. Το system launch screen παραμένει αυτόματα παραγόμενο. Απαιτείται έλεγχος actool για SVG app icon και πιθανή μετατροπή σε opaque PNG. CI 46263128428 queued, δύο προηγούμενα cancelled. Δεν προστέθηκαν tests. Έλεγχος εμπορικού σήματος εκκρεμεί.

## Εικοστός έβδομος κύκλος — 29/11/2026
- StoreKit 2: provisional monthly/yearly IDs, product discovery, verified current entitlements, transaction updates, purchase/restore methods, bilingual preview. Checkout and restore UI deliberately disabled; all content remains free during development. No prices or App Store Connect products created. CI 46263252435 pending; no new tests, sandbox and expiry/refund validation pending.

## Εικοστός όγδοος κύκλος — 29/11/2026
- CI 46263374157 pending, τέσσερα προηγούμενα cancelled. Διορθώθηκε κοινό SwiftUI identity στα δύο review views, προστέθηκε έλεγχος άδειας κάμερας και ImageIO thumbnail έως 2048px για εισαγωγή. Camera JPEG conversion παραμένει πιθανό memory spike. Προστέθηκε scripts/prepare-local.sh και DEVICE_QA.md. Δεν εκτελέστηκε Xcode εδώ και δεν προστέθηκαν tests. Επόμενο: πραγματικό local build, διόρθωση compiler errors και device QA πριν νέες λειτουργίες.

## Device QA — 29/11/2026
- Screenshots πραγματικού iPhone: onboarding, home, lesson steps 1/2, studio, review, gallery, progress εμφανίστηκαν. Μικτό dark/light λόγω σταθερής paper παλέτας και system appearance. Προσωρινό root preferredColorScheme(.light) για συνεπή εμφάνιση. Εκκρεμεί rebuild/device verification, πλήρες adaptive theme, redesign και εκπαιδευτική αναβάθμιση. Δεν επιβεβαιώθηκαν camera capture, persistence ή αγορές από screenshots.

## Artora 2.0 — κύκλος 1
- Progressive Path.trimmedPath reveal στο τρέχον βήμα, replay, cancellable task, Reduce Motion, λευκός καμβάς και λευκό κείμενο κύριου κουμπιού. Τα 50 μαθήματα παραμένουν ίδια. Εκκρεμεί Xcode build, έλεγχος animation στη συσκευή και παιδαγωγική αναβάθμιση. Δεν προστέθηκαν tests.

## Artora 2.0 — κύκλος 2
- Semantic stroke styles για έξι advanced lessons, διαφορετικά πάχη/opacity, dashed guides, shadow fill και toggle βοηθητικών γραμμών. Static references αμετάβλητα. Δύο νέα tests authored, execution pending. Δεν πρόκειται ακόμη για ρεαλιστικό graphite rendering ή πλήρη ανασχεδίαση καταλόγου.

## Artora 2.0 — κύκλος 3
- GraphiteRenderer: τρία επίπεδα γραμμής, deterministic paper grain, persistent toggle, διατήρηση ενεργού πράσινου stroke και legacy reference masks. Δύο νέα tests authored. Εκκρεμεί build και device QA. Πρόκειται για προσομοίωση υφής, όχι φυσικό μοντέλο γραφίτη ή ρεαλιστικές νέες εικονογραφήσεις.

## Artora 2.0 — κύκλος 4
- Interactive Lesson Player: play/pause, replay, scrubber, 4 ταχύτητες με αποθήκευση, μεγαλύτερος καμβάς, Reduce Motion. Τρία νέα unit tests authored. Εκκρεμεί Xcode build και device QA. Η επέκταση καμβά δεν είναι pinch-to-zoom. Ο playback task παραμένει ενεργός όσο εμφανίζεται το μάθημα, απαιτείται έλεγχος κατανάλωσης.

## Artora 2.0 — κύκλος 5
- ShadingRenderer: radial/linear gradients, cast shadow, hatch/crosshatch geometry, 2H/HB/2B/6B opacity presets, localized persistent controls. Εφαρμογή σε τέσσερα μαθήματα (sphere-shading, cylinder, cone, crosshatch). Τρία νέα tests authored. Εκκρεμεί build, visual QA και επέκταση καταλόγου. Δεν αποτελεί φυσική προσομοίωση γραφίτη ή γενικό 3D lighting engine.

## Artora 2.0 — κύκλος 6A
- Apple pilot: έξι δίγλωσσα βήματα, νέα διανυσματικά σχέδια, οδηγοί, λεπτομέρειες, γραμμοσκίαση και tonal/cast shadow. 50 μαθήματα, 160 βήματα, ένα νέο test authored. Η εικόνα αναφοράς του μήλου άλλαξε, απαιτείται coach regression. Εκκρεμούν 49 μαθήματα, build και οπτικός/παιδαγωγικός έλεγχος.

## Artora 2.0 — κύκλος 6Β (παρτίδα 1)
- Flower και mushroom: έξι δίγλωσσα βήματα έκαστο, νέα paths, construction guides, λεπτομέρειες και γραμμοσκίαση. 3/50 αναβαθμισμένα, 166 βήματα, 65 tests authored. Δεν προστέθηκαν tonal gradients στα δύο νέα μαθήματα. Εκκρεμούν υπόλοιπα φύσης, build και visual/coach QA.

## Artora 2.0 — κύκλος 6Β (παρτίδα 2)
- Φύλλο, δέντρο, κάκτος, βουνό: έξι δίγλωσσα στάδια έκαστο, NatureIllustrations, guides και hatching. 7/50 αναβαθμισμένα, 177 βήματα, 66 tests authored. Εκκρεμεί build, visual/coach QA. Δεν προστέθηκαν gradients στα τέσσερα μαθήματα.

## Artora 2.0 — κύκλος 6Γ
- Γάτα, ψάρι, πεταλούδα, κουκουβάγια, κουνέλι, χελώνα, πουλί: έξι δίγλωσσα στάδια έκαστο, 42 νέα vector paths, guides και hatching. 14/50 αναβαθμισμένα, 197 βήματα, 67 tests authored. Εκκρεμεί build, visual/coach QA και ανατομική αξιολόγηση. Δεν προστέθηκαν tonal gradients.

## Artora 2.0 — κύκλος 6Δ
- Κούπα, σπίτι, ιστιοπλοϊκό, χαρταετός, αυτοκίνητο, μπουκάλι, φωτιστικό, ποδήλατο: έξι δίγλωσσα στάδια έκαστο, 48 vector paths, guides και hatching. 22/50 αναβαθμισμένα, 221 βήματα, 68 tests authored. Εκκρεμεί build, visual/coach QA. Δεν προστέθηκαν tonal gradients ή φυσική προσομοίωση υλικών.

## Artora 2.0 — κύκλος 6Ε
- Βασικά σχήματα, κύβος, δρόμος, σφαίρα, κύλινδρος, κώνος, crosshatch, προοπτική δύο σημείων: έξι δίγλωσσα στάδια έκαστο, 48 vector paths, remapped shading renderer. 30/50 αναβαθμισμένα, 244 βήματα, 69 tests authored. Εκκρεμεί build, visual/coach QA και γεωμετρική αξιολόγηση.

## Artora 2.0 — κύκλος 6ΣΤ
- Πρόσωπο, μάτι, μύτη, χείλη, αυτί, προφίλ, χέρι, φιγούρα: έξι δίγλωσσα στάδια, 48 vector paths. 38/50 αναβαθμισμένα, 266 βήματα, 70 tests authored. Εκκρεμεί build, ανατομική/οπτική αξιολόγηση και coach regression. Γραμμοσκίαση χωρίς tonal gradients.

## Artora 2.0 — κύκλος 6Ζ
- Καμάρα, πύργος, γέφυρα, δωμάτιο, φάρος, σκάλα: έξι δίγλωσσα στάδια, 36 vector paths. 44/50 αναβαθμισμένα, 283 βήματα, 71 tests authored. Εκκρεμεί build, γεωμετρική/οπτική αξιολόγηση και coach regression.

## Artora 2.0 — κύκλος 6Η
- Λίμνη, ακτή, καταρράκτης, κοιλάδα, έρημος, δάσος: έξι δίγλωσσα στάδια, 36 vector paths. Source audit: 50 lessons, 300 steps, 0 exceptions. 73 tests authored. Εκκρεμεί build, visual QA και coach regression.

## Artora 2.0 — 7Α
- Static audit found stale expectations in five test files. Updated stage counts, stroke roles and production renderer routing; retained nonempty-path assertions. No tests removed. CI execution pending; not a verified build.

## Artora 2.0 — 7Β local build validation (2026-12-01)
- User-provided Mac build log confirms BUILD SUCCEEDED for commit 0a90377, Debug iOS Simulator SDK 27.2, arm64/x86_64, deployment target 17.0. AppIntents metadata warning nonblocking. Unit tests, runtime and physical-device validation remain pending.

## Artora 2.0 — 7Β regression validation complete (2026-12-01)
- User-provided local Xcode output: TEST SUCCEEDED, 73 tests, 0 failures, 0 unexpected, 1.823 s execution. Tested code baseline 0a90377; subsequent ledger-only commit 773281a. Simulator build and unit regression gate passed. Physical device, visual/pedagogical QA and release gates remain open. Next: Premium GUI 2.0.

## Artora 2.0 — 8Α
- Premium design tokens, reusable card/button/section heading, initial Home and onboarding integration. Existing palette compatibility and forced light mode retained. No new tests; 73/73 applies to previous baseline only. New build and visual QA pending.

## Artora 2.0 — 8Β
- Five-page onboarding with language, level, interest, daily practice intention and recommended lesson. Existing onboarding key preserved; existing users can reopen from settings. No notifications, no duration-based ranking. New build/device QA pending; 73 baseline tests unchanged.

## Artora 2.0 — 8Γ
- Redesigned Home: forest hero, graphite preview, real completion count, saved daily goal, seven category tiles, searchable catalog and direct Studio/Review tab routing. Goal remains informational. Existing lesson assets reused; no new artwork or tests. Build and visual QA pending.

## Artora 2.0 — 8Δ
- Premium Academy Explorer: seven illustrated collections with actual completion, first three recommended lessons, combined category/difficulty/favorites/search filters, independent favorite controls and retained chapter navigation. No new tests; baseline 73/73 predates GUI changes. Build and visual QA pending.

## Artora 2.0 — 8Ε
- Numbered interactive stages, consolidated progress, collapsible drawing tools, hidden tab bar, review sheet, semantic typography and primary CTA. Playback loop exits when paused/complete. Review reference still manually selected; no new tests or build verification.

## Artora 2.0 — 8ΣΤ
- Contextual review preselects current lesson, explicitly compares final-stage reference, pauses narration/playback, adds premium review and advice cards and unsupported-image message. Existing geometric comparison and rule-based advice retained; no trained AI or new tests. Build/device QA pending.

## Artora 2.0 — 8Ζ
- Premium Studio: native PencilKit pencil/pen/marker, eight colors and custom picker, accessible tool buttons, focus mode, existing editable save and gallery export. Load once per view instance with explicit failure message. No new tests; build/device QA pending.

## Artora 2.0 — 8Η
- Premium gallery cards, title search, date sort, 480px ImageIO thumbnails, full-screen detail and native ShareLink. Existing storage schema unchanged; all JPEG records still loaded in memory. No new tests; build/device QA pending.

## Artora 2.0 — 8Θ
- Premium progress dashboard, actual completion ring, seven collection progress bars, five achievement thresholds, editable daily intention, recommended lesson and retained settings/personal lessons. No historical tracking or new tests. Build/device QA pending.

## Artora 2.0 — 8Ι
- Typed native tab selection, shorter Greek studio label, shared paper navigation surface and home navigation visibility. All ten GUI cycles implemented in source; no new tests or verified build. Forced light appearance retained. Next: integrated build and regression/device QA.

## Artora 2.0 — Regression verification (2026-12-01)
- User-provided Mac run: `git pull --ff-only origin feature/ios-foundation` fast-forwarded `0a90377` to `8e86fac`; `xcodegen generate` succeeded; `xcodebuild test` on an available iPhone Simulator returned `TEST SUCCEEDED`, 73 tests, 0 failures, 0 unexpected, total tests ~1.945 seconds.
- GitHub Actions run 46733974468 for head `8e86fac91cd5cf9b79c7b6a701d78bb7cb5198e8`: completed/success; https://github.com/georgalaskostas-alt/Artora/actions/runs/46733974468.
- Verified: simulator build and automated regression tests. Not verified: physical iPhone launch, camera permissions/capture, PencilKit gestures, artwork persistence/recovery, layout/accessibility, memory under large galleries, real artwork evaluation, release flows.
- Next: open current Xcode project and run on paired iPhone; preserve app storage (do not delete installed app) until persistence is validated; perform device QA checklist; document defects with screenshots/logs.

## Artora 2.0 — Physical iPhone smoke test (2026-12-01)
- User reports PASS for all seven checks: launch/new Home, five tabs, six-stage lesson playback, Studio drawing/save/reload, camera/photo import, gallery display/share, progress persistence after relaunch.
- Evidence: user-reported checklist, not independently observed or instrumented. Exact installed commit/device OS not independently verified. Upgrade migration, visual quality, accessibility, iPad, performance, real-artwork coach validation and StoreKit release flows remain unverified.
- Next: visual QA screenshots, release readiness audit, educational content review, TestFlight preparation. Do not equate smoke-test success with release approval.

## Artora 2.0 — Visual QA (2026-12-01)
- Reviewed six user-provided physical iPhone screenshots: lesson, home, studio, review, empty gallery, progress.
- Visible defects: blank second Studio tool icon; excessive top whitespace in Review/Gallery/Progress; oversized lesson playback controls; inconsistent navigation headings; English min in Greek progress; low-contrast secondary text; simple vector apple illustration rather than convincing graphite artwork. Home hero occupies substantial vertical space. Native translucent tab bar overlays scrolling content; verify bottom content reachability rather than assume clipping.
- Release priority: fix visible UI defects, improve lesson artwork and teaching quality, validate coach with real drawings. Empty gallery and zero progress screenshots do not independently establish persistence failure or success. No code changes in this audit.

## Artora 3.0 — 3.1 UI refinement
- Replaced missing pen.tip symbol with pencil; inline navigation titles for Studio, Review, Gallery and Progress; hide Studio navigation in focus mode; smaller home hero, localized coach and progress units; compact lesson playback, instruction before tools, stronger helper text contrast; gallery empty-state actions route to Studio/Review. Added bottom padding on Home and Progress. No storage changes. Simulator build and physical visual verification pending; no claim that whitespace or symbol issues are resolved until checked.

## Artora 3.0 — 3.2 Advanced Drawing Engine foundation
- Added Codable DrawingSample/DrawingStroke with bounded coordinates, pressure, width, opacity and duration; interpolated partial samples and duration-weighted sequential timeline. Added PressureStrokeRenderer with pressure-dependent segment width and opacity. Four new unit tests authored (77 total expected). Existing lesson renderer unchanged; new engine not yet connected to lesson content. No physical graphite simulation or real-time stylus capture claimed. Build and tests pending. Next: graphite rendering and pilot lesson integration.

## Artora 3.0 — 3.3 Graphite pilot
- Added deterministic tonal field and grain, clipped curved hatching and progressive cast shadow for apple stages 5–6 when teaching graphite and shading enabled. Existing outlines and geometric comparison reference unchanged. Three new tests authored (80 total expected). Up to 5760 hatch segments per frame; performance and visual quality unverified. Pressure timeline not yet integrated. Next: sequential authored strokes and performance measurement. Build/tests pending.

## Artora 3.0 — 3.4 Sequential stroke pilot
- Authored 15 pressure-aware cubic strokes for apple stages 2–4 (6 outline, 4 stem/detail, 5 leaf). 33 samples per stroke; duration-weighted sequential playback integrated in graphite teaching mode. Existing guide, shading, cast shadow and comparison reference retained. Three tests authored (83 total expected). Stage playback remains normalized to existing player duration; no live pen capture, direction arrow, or per-stroke controls yet. Build, visual quality and performance unverified. Next: verify pilot before catalog migration.

## Artora 3.0 — 3.5A reusable stroke migration
- GitHub Actions 48140553147 completed successfully for e38adbab (3.4 baseline). Added PathStrokeAdapter converting existing line/quadratic/cubic/close elements to pressure samples, preserving separate subpaths. Integrated simple-leaf stages 2–6 in graphite mode; apple authored strokes retained. Three tests authored (86 expected). Adapter skips invalid strokes; broader migration requires geometry validation and performance checks. This is playback conversion, not new artist-reviewed artwork. New build and device QA pending.

## Artora 3.0 — 3.5B Nature Academy
- CI 48815697589 success for 2beb73a. Extended pressure playback to flower, mushroom, tree, cactus and mountain, retaining leaf and authored apple pilot (7/50 lessons). Adapter now rejects entire stage on invalid geometry and renderer falls back to original path. Added two tests covering 30 converted stages and invalid geometry (88 tests expected). No new artwork or tonal shading for these five lessons; existing hatch geometry retained. New CI and device performance/visual QA pending.

## Artora 3.0 — 3.5C Animal Academy
- Enabled pressure playback for all seven animal lessons (14/50 migrated). Construction guides and original-path fallback retained. Adapter timing now uses sampled curve length instead of endpoint chord, including closed curves. Two tests authored for 35 animal stages and curve duration (90 expected). Previous Nature CI 48878114497 pending at inspection; current build, tests and device QA pending. Existing animal artwork and hatch geometry unchanged; no new tonal rendering claimed.

## Artora 3.0 — 3.5D Object Academy
- Enabled pressure playback for eight object lessons (22/50 migrated). Existing guide and fallback behavior retained. Added two tests covering 40 non-guide stages and ellipse closure/timing (92 expected). Animal CI 48878389218 pending at inspection; Nature CI cancelled by newer runs. Current CI and physical visual/performance QA pending. No new artwork or tonal shading. Next: Drawing Fundamentals.

## Artora 3.0 — 3.5E Drawing Fundamentals
- CI 48878632144 success for 9d04ffe. Enabled pressure playback for eight fundamentals lessons (30/50 migrated), excluding construction guides including sphere stage 3. Existing shading renderer retained. Adapter now accepts semantic opacity; hatching remains lighter across migrated lessons. Two tests authored for 39 non-guide stages, nine guide roles and opacity validation (94 expected). New CI and device QA pending; no new artwork or physical shading model.

## Artora 3.0 — 3.5ST Portrait Academy
- CI 48962661921 success for 0d84541. Enabled pressure playback for eight portrait/anatomy lessons (38/50 migrated). Refined semantic line roles for portrait facial features, nose, ear and iris while retaining eyelid outlines, guides and hatching. Two tests authored for 40 non-guide stages and semantic roles (96 expected). Existing geometry retained; no anatomical or artistic validation claimed. Current CI and device QA pending.

## Artora 3.0 — 3.5Z Architecture Academy
- CI 48964137701 success for 2f30fd1. Enabled pressure playback for six architecture lessons (44/50 migrated), retaining construction guides, semantic opacity and original-path fallback. Two tests authored for 30 non-guide stages, six guide roles and inclusive canvas boundary endpoints (98 expected). Existing architectural geometry unchanged; no new artwork or perspective accuracy certification. Current CI and physical device QA pending. Next: Landscape Academy.

## Artora 3.0 — 3.5H Landscape Academy
- Enabled pressure playback for six landscape lessons; all 50 lesson IDs now integrated into the new playback pipeline, with guide and specialized shading exceptions. Two tests authored for 30 non-guide landscape stages and catalog uniqueness/300 stage count (100 expected). Architecture CI 48968474969 in progress at inspection. Current CI and physical visual/performance QA pending. Existing artwork retained. Next: verify full migration and address renderer performance before Intelligent Drawing Coach.

## Artora 3.0 — 3.5TH Engine Stabilization
- CI 48969149557 success for 442aeb1 (full migration). Added immutable prepared catalog for 50 lessons, caching paths, roles and sampled strokes once per process; unknown IDs are not cached. Renderer reuses prepared data, preserving apple special shading, construction guides and fallback. Two parity tests authored (102 expected). Initial catalog construction and retained memory cost not measured; no FPS or latency improvement claimed. Current CI and device profiling pending. Next: Intelligent Drawing Coach.

## Artora 3.0 — 3.6A Regional Drawing Coach
- Verified repository already contains 3.4–3.5 migration and prepared catalog. Added 3x3 regional mismatch localization, one dominant region per missing/extra mask, minimum count and abstention on retake or malformed masks. Bilingual regional tips integrated in coach UI. Three tests authored (105 expected). Heuristic only; no semantic anatomy, calibrated confidence or artist validation. New CI and device QA pending.

## Artora 3.0 — 3.6B Proportion diagnostics
- Added bounding-box aspect ratio and reference-relative horizontal ink balance tips, suppressing advice on low correspondence or insufficient geometry. Integrated bilingual cards and narration. Three tests authored (108 expected). Thresholds heuristic; ink balance is not anatomical symmetry; rotation of original mask may clip edges. No new build/device validation. Next: contour and exercise prioritization.

## Artora 3.0 — 3.6C Adaptive correction plan
- Added deterministic prioritized practice plan (retake override, proportions, outline practice, cleanup, balance, details, recall), maximum three exercises, bilingual numbered UI and narration. Four tests authored (112 expected). Outline advice uses existing line coverage, not independent contour segmentation. Suggested durations are instructional estimates, not measured practice. Build/tests and device QA pending. Next: contour-specific analysis and validation.

## Artora 3.0 — 3.6D Exterior contour
- Added four-connected exterior background flood fill, enclosed-area gate and exterior ink comparison on aligned masks. Integrated optional contour metric and exercise prioritization; open shapes fall back to existing coverage. Three tests authored (115 expected). Disconnected exterior marks and gaps can affect extraction; no semantic contour or real-world accuracy claim. Build and device validation pending.

## Artora 3.0 — 3.6E Coach consistency validation
- Fixed disagreement between contour-aware practice plan and generic displayed/spoken advice by using one contour-aware decision function. Invalid contour falls back to overall coverage; invalid overall metrics abstain. Four tests authored (119 expected), including 512 decision combinations. Prior CI 49009630710 pending at inspection; no current test execution, device timing or human validation confirmed. Next: verify CI and camera guidance prototype.

## Artora 3.0 — 3.7A Live camera foundation
- Added rear AVFoundation session on serial queue, permission handling, generation guard for permission callbacks, stop on disappearance/inactive scene, live preview, lesson picker and manual opacity overlay. Review screen navigation added. No frame output, paper registration, automatic orientation handling, interruption recovery or live assessment yet. No audio capture or upload. 119 existing tests expected; no new tests or verified build/device camera test. Next: frame pipeline and paper detection.

## Artora 3.0 — 3.7B Paper candidate detection
- Added AVCaptureVideoDataOutput with late-frame discard and Vision rectangle detection at most 2 Hz on serial camera queue. Added bilingual candidate status; explicit Combine import and NSObject delegate conformance. Rectangle observations contain corners but only detection status is published; no coordinate mapping, tracking, paper identity verification or perspective correction yet. Raw buffer orientation used. No new tests, build or device verification. Next: corner geometry and preview mapping.

## Artora 3.0 — 3.7C Corner tracking
- Added validated convex normalized quadrilateral, exponential smoothing (40% new sample), reset on large movement or missed detection. Published corners and mapped raw Vision coordinates through preview layer conversion; green outline prototype. Three tests authored (122 expected). Preview orientation mapping and actual device accuracy unverified; no perspective correction yet. Next: rectified paper frame.

## Artora 3.0 — 3.7D/E Rectified paper prototype
- Added Core Image perspective correction using unsmoothed corners from the same frame, bounded output to 768px, reusable CIContext and optional rectified preview with reference overlay. Rectified preview updates at sampled frame rate, not full video rate. Overlay remains approximate, not calibrated to pencil placement. No new tests or device verification. Next: physical device geometry and performance validation before automated live advice.


## Artora 3.0 — macOS signing readiness (12 Dec 2026)
- On Mac mini (`Georgalass-Mac-Mini`), Apple Distribution certificate for Team ID `5N7C7P29DB` was issued and imported into the login Keychain alongside the matching private key. Modulus SHA-256 matched; PKCS#12 integrity was verified, and Keychain import reported `1 identity imported`.
- Installed Apple's WWDR G3 intermediate certificate in the login Keychain, resolving the prior `0 valid identities found` status. Final command `security find-identity -v -p codesigning` returned exactly `1 valid identities found` for `Apple Distribution: KONSTANTINOS GEORGALAS (5N7C7P29DB)`.
- Prior Mac mini simulator test run passed 122/122 tests; physical live-camera geometry remains unvalidated. No signed archive, provisioning profile, App Store Connect record, or TestFlight build has been verified yet.
- Next: register or verify explicit App ID `com.artora.academy`, create App Store Connect provisioning profile using the verified distribution certificate, install profile on build host, then configure signing/versioning and archive.
- Never commit `.key`, `.p12`, provisioning profiles or account credentials to the repository.
