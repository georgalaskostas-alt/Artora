import SwiftUI
import UIKit
import ImageIO

struct GalleryView: View {
    @EnvironmentObject private var gallery: GalleryStore
    @EnvironmentObject private var progress: ProgressStore
    var openStudio: () -> Void = {}
    var openReview: () -> Void = {}
    @State private var pending: GalleryArtwork?
    @State private var failed = false
    @State private var search = ""
    @State private var newestFirst = true
    private var greek: Bool { progress.preferredLanguage == .greek }
    private func tr(_ en: String, _ el: String) -> String { greek ? el : en }
    private var visible: [GalleryArtwork] {
        gallery.artworks.filter { search.isEmpty || $0.title.localizedCaseInsensitiveContains(search) }
            .sorted { newestFirst ? $0.created > $1.created : $0.created < $1.created }
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ArtoraSectionHeading(title: tr("Your personal gallery", "Η προσωπική σου πινακοθήκη"), subtitle: tr("Every drawing tells a story.", "Κάθε σχέδιο αφηγείται μια ιστορία."))
                Label("\(gallery.artworks.count) " + tr("artworks", "έργα"), systemImage: "photo.on.rectangle").artoraCard(featured: true)
                if gallery.loadFailed {
                    Label(tr("Some artworks could not be loaded.", "Ορισμένα έργα δεν φορτώθηκαν."), systemImage: "exclamationmark.triangle").font(.caption).artoraCard()
                }
                if gallery.artworks.isEmpty {
                    ContentUnavailableView(tr("Your collection", "Η συλλογή σου"), systemImage: "photo.on.rectangle", description: Text(tr("Save a drawing from Review or Studio.", "Αποθήκευσε ένα σχέδιο από τον έλεγχο ή το εργαστήριο.")))
                    Button(action: openStudio) { Label(tr("Create a drawing", "Δημιούργησε ένα σχέδιο"), systemImage: "pencil") }.buttonStyle(ArtoraPrimaryButtonStyle())
                    Button(action: openReview) { Label(tr("Import a drawing", "Εισαγωγή σχεδίου"), systemImage: "photo") }.buttonStyle(.bordered)
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        TextField(tr("Search artworks", "Αναζήτηση έργων"), text: $search).textFieldStyle(.roundedBorder)
                        Picker(tr("Sort", "Ταξινόμηση"), selection: $newestFirst) {
                            Text(tr("Newest", "Νεότερα")).tag(true)
                            Text(tr("Oldest", "Παλαιότερα")).tag(false)
                        }.pickerStyle(.segmented)
                    }.artoraCard()
                    if visible.isEmpty { Text(tr("No matching artworks.", "Δεν βρέθηκαν έργα.")).artoraCard() }
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 145), spacing: 12)], spacing: 12) {
                        ForEach(visible) { item in
                            VStack(alignment: .leading, spacing: 8) {
                                NavigationLink {
                                    GalleryArtworkDetail(item: item, greek: greek)
                                } label: {
                                    VStack(alignment: .leading, spacing: 8) {
                                        GalleryThumbnail(data: item.jpeg)
                                            .frame(height: 150).frame(maxWidth: .infinity)
                                            .background(ArtoraTheme.paper, in: RoundedRectangle(cornerRadius: 12))
                                        Text(item.title).font(.headline)
                                        Text(item.created, style: .date).font(.caption).foregroundStyle(ArtoraTheme.muted)
                                    }.foregroundStyle(ArtoraTheme.ink)
                                }.buttonStyle(.plain)
                                Button(role: .destructive) { pending = item } label: {
                                    Label(tr("Delete", "Διαγραφή"), systemImage: "trash").font(.caption).frame(minHeight: 44)
                                }
                            }.artoraCard()
                        }
                    }
                }
            }.padding(ArtoraTheme.Space.page).frame(maxWidth: 900).frame(maxWidth: .infinity)
        }.background(ArtoraTheme.paper.ignoresSafeArea())
        .artoraNavigationSurface()
        .navigationTitle(tr("Gallery", "Συλλογή"))
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(tr("Delete artwork?", "Διαγραφή έργου;"), isPresented: Binding(get: { pending != nil }, set: { if !$0 { pending = nil } }), titleVisibility: .visible) {
            Button(tr("Delete", "Διαγραφή"), role: .destructive) {
                if let item = pending { do { try gallery.remove(item) } catch { failed = true } }
                pending = nil
            }
        }
        .alert(tr("Deletion failed", "Αποτυχία διαγραφής"), isPresented: $failed) { Button("OK", role: .cancel) {} }
    }
}

private struct GalleryThumbnail: View {
    let data: Data
    @State private var thumbnail: UIImage?
    var body: some View {
        Group {
            if let thumbnail { Image(uiImage: thumbnail).resizable().scaledToFit() }
            else { Image(systemName: "photo").foregroundStyle(ArtoraTheme.muted) }
        }.task {
            let cg = await Task.detached(priority: .utility) {
                guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil as CGImage? }
                return CGImageSourceCreateThumbnailAtIndex(source, 0, [
                    kCGImageSourceCreateThumbnailFromImageAlways: true,
                    kCGImageSourceCreateThumbnailWithTransform: true,
                    kCGImageSourceThumbnailMaxPixelSize: 480
                ] as CFDictionary)
            }.value
            if !Task.isCancelled, let cg { thumbnail = UIImage(cgImage: cg) }
        }.accessibilityHidden(true)
    }
}

private struct GalleryArtworkDetail: View {
    let item: GalleryArtwork
    let greek: Bool
    @State private var fullScreen = false
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if let image = UIImage(data: item.jpeg) {
                    Image(uiImage: image).resizable().scaledToFit().artoraCard()
                    Button { fullScreen = true } label: {
                        Label(greek ? "Πλήρης οθόνη" : "Full screen", systemImage: "arrow.up.left.and.arrow.down.right")
                    }.buttonStyle(ArtoraPrimaryButtonStyle())
                    ShareLink(item: Image(uiImage: image), preview: SharePreview(item.title, image: Image(uiImage: image))) {
                        Label(greek ? "Κοινοποίηση" : "Share", systemImage: "square.and.arrow.up")
                    }.buttonStyle(.bordered)
                } else {
                    Text(greek ? "Η εικόνα δεν είναι διαθέσιμη." : "Image unavailable.")
                }
                Text(item.created, style: .date).foregroundStyle(ArtoraTheme.muted)
            }.padding(ArtoraTheme.Space.page)
        }.background(ArtoraTheme.paper.ignoresSafeArea())
        .navigationTitle(item.title)
        .fullScreenCover(isPresented: $fullScreen) {
            VStack {
                HStack {
                    Spacer()
                    Button { fullScreen = false } label: { Image(systemName: "xmark.circle.fill").font(.title).frame(width: 44, height: 44) }
                        .accessibilityLabel(greek ? "Κλείσιμο" : "Close")
                }.padding()
                Spacer()
                if let image = UIImage(data: item.jpeg) { Image(uiImage: image).resizable().scaledToFit() }
                Spacer()
            }.background(Color.black.ignoresSafeArea()).foregroundStyle(.white)
        }
    }
}
