import SwiftUI
struct PrivacyOverviewView: View {
    let greek: Bool
    var body: some View {
        List {
            Section(greek ? "Φωτογραφίες" : "Photos") {
                Text(greek ? "Η ανάλυση φωτογραφιών γίνεται στη συσκευή. Η κάμερα χρησιμοποιείται όταν την επιλέγεις." : "Photo analysis takes place on your device. The camera is used when you select it.")
            }
            Section(greek ? "Αποθήκευση" : "Storage") {
                Text(greek ? "Η πρόοδος, τα έργα και τα προσωπικά μαθήματα αποθηκεύονται τοπικά. Ενδέχεται να συμπεριλαμβάνονται στα αντίγραφα ασφαλείας της συσκευής." : "Progress, artwork and personal lessons are stored locally. They may be included in device backups.")
                Text(greek ? "Μπορείς να διαγράψεις έργα και προσωπικά μαθήματα από τις αντίστοιχες συλλογές." : "You can delete artwork and personal lessons from their respective collections.")
            }
            Section(greek ? "Αξιολόγηση" : "Assessment") {
                Text(greek ? "Οι πειραματικές συγκρίσεις δεν αποτελούν βαθμολογία καλλιτεχνικής ικανότητας." : "Experimental comparisons are not a grade of artistic ability.")
            }
        }.navigationTitle(greek ? "Απόρρητο" : "Privacy")
    }
}
