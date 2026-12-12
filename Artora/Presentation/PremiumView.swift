import SwiftUI
import StoreKit
struct PremiumView: View {
    @EnvironmentObject private var store: SubscriptionStore
    let greek: Bool
    var body: some View {
        ScrollView {
            VStack(spacing:20) {
                BrandMark().frame(width:96,height:96)
                Text("Artora Premium").font(.largeTitle.bold())
                Text(greek ? "Προεπισκόπηση συνδρομών. Όλα τα μαθήματα παραμένουν διαθέσιμα στη δοκιμαστική έκδοση." : "Subscription preview. All lessons remain available in the test version.").multilineTextAlignment(.center)
                if store.premium { Label(greek ? "Ενεργή συνδρομή" : "Active subscription",systemImage:"checkmark.seal") }
                ForEach(store.products,id: \.id) { product in
                    VStack(alignment:.leading,spacing:8) {
                        Text(product.displayName).font(.headline)
                        Text(product.description)
                        Text(product.displayPrice + (product.id.hasSuffix(".monthly") ? (greek ? " / μήνα" : " / month") : (greek ? " / έτος" : " / year"))).font(.title2.bold())
                    }.frame(maxWidth:.infinity,alignment:.leading).padding().background(ArtoraTheme.soft,in:RoundedRectangle(cornerRadius:16))
                }
                Text(greek ? "Οι αγορές δεν είναι ακόμη ενεργοποιημένες." : "Purchases are not enabled yet.").font(.caption)
                Button(greek ? "Ανανέωση" : "Refresh") { Task { await store.load() } }.disabled(store.busy)
                if store.busy { ProgressView() }
            }.padding(24).foregroundStyle(ArtoraTheme.ink)
        }.background(ArtoraTheme.paper).navigationTitle("Premium").task { await store.load() }
    }
}
