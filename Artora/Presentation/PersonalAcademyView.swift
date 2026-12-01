import SwiftUI
import UIKit

struct PersonalAcademyView: View {
    let greek: Bool
    @State private var lessons: [PersonalLesson] = []
    @State private var storageError = false
    private let store = PersonalLessonStore()
    var body: some View {
        List {
            if lessons.isEmpty { Text(greek ? "Δημιούργησε και αποθήκευσε ένα μάθημα από φωτογραφία." : "Create and save a photo lesson.") }
            ForEach(lessons) { lesson in
                NavigationLink {
                    SavedLessonView(lesson: lesson, greek: greek)
                } label: {
                    HStack(spacing: 14) {
                        if let data = lesson.stages.last, let image = UIImage(data: data) {
                            Image(uiImage: image).resizable().scaledToFit().frame(width: 64, height: 64).background(.white).clipShape(RoundedRectangle(cornerRadius: 12)).accessibilityHidden(true)
                        }
                        VStack(alignment: .leading, spacing: 8) {
                        Text(lesson.title).font(.headline)
                        ProgressView(value: lesson.completed ? 1 : Double(lesson.step + 1) / 4).tint(ArtoraTheme.accent)
                        Text(lesson.completed ? (greek ? "Ολοκληρώθηκε" : "Completed") : "\(lesson.step+1) / 4").font(.caption)
                        }
                    }.padding(.vertical, 6)
                }
            }.onDelete { offsets in
                do { for index in offsets { try store.remove(lessons[index].id) }; reload() }
                catch { reload(); storageError = true }
            }
            if storageError { Text(greek ? "Σφάλμα αποθήκευσης ή ανάγνωσης." : "Storage or reading error.").foregroundStyle(.red) }
        }.scrollContentBackground(.hidden).background(ArtoraTheme.paper).navigationTitle(greek ? "Τα μαθήματά μου" : "My lessons").onAppear { reload() }
    }
    private func reload() { do { lessons = try store.load(); storageError = false } catch { storageError = true } }
}

struct SavedLessonView: View {
    @State var lesson: PersonalLesson
    let greek: Bool
    @State private var storageError = false
    private let store = PersonalLessonStore()
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("\(lesson.step+1) / 4").font(.headline)
                if lesson.stages.indices.contains(lesson.step), let image = UIImage(data: lesson.stages[lesson.step]) {
                    Image(uiImage: image).resizable().scaledToFit().background(.white)
                }
                Text((greek ? ["Σχεδίασε το βοηθητικό πλαίσιο.", "Σχεδίασε τις έντονες γραμμές.", "Πρόσθεσε τις νέες γραμμές.", "Ολοκλήρωσε τις λεπτομέρειες."] : ["Draw the construction guides.", "Draw the strongest lines.", "Add the new lines.", "Finish the details."])[lesson.step])
                HStack {
                    Button(greek ? "Πίσω" : "Back") { change(-1) }.disabled(lesson.step == 0)
                    Spacer()
                    Button(greek ? "Επόμενο" : "Next") { change(1) }.disabled(lesson.step == 3)
                }.buttonStyle(.bordered)
                if lesson.step == 3 { Button(greek ? "Ολοκλήρωση" : "Complete") { var next = lesson; next.completed = true; persist(next) }.disabled(lesson.completed).buttonStyle(.borderedProminent) }
                if storageError { Text(greek ? "Δεν αποθηκεύτηκε η πρόοδος." : "Progress could not be saved.").foregroundStyle(.red) }
            }.padding()
        }.navigationTitle(lesson.title)
    }
    private func change(_ delta: Int) { var next = lesson; next.step += delta; persist(next) }
    private func persist(_ next: PersonalLesson) { do { try store.save(next); lesson = next; storageError = false } catch { storageError = true } }
}
