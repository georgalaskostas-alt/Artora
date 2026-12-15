import StoreKit
import SwiftUI

@MainActor final class SubscriptionStore: ObservableObject {
    static let ids: Set<String> = ["com.artora.academy.premium.monthly","com.artora.academy.premium.yearly"]
    @Published private(set) var products: [Product] = []
    @Published private(set) var premium = false
    @Published private(set) var busy = false
    @Published private(set) var status: Status = .idle
    enum Status { case idle, unavailable, pending, failed, restored }
    private var updates: Task<Void,Never>?
    init() {
        updates = Task { [weak self] in
            for await result in Transaction.updates {
                guard let self else { return }
                if case .verified(let transaction) = result, Self.ids.contains(transaction.productID) {
                    await self.refresh()
                    await transaction.finish()
                }
            }
        }
    }
    deinit { updates?.cancel() }
    func refresh() async {
        var active = false
        for await result in Transaction.currentEntitlements {
            if case .verified(let t) = result, Self.ids.contains(t.productID), t.revocationDate == nil, !t.isUpgraded { active = true }
        }
        premium = active
    }
    func load() async {
        guard !busy else { return }
        busy = true; defer { busy = false }
        await refresh()
        do {
            products = try await Product.products(for: Self.ids).sorted { $0.id < $1.id }
            status = products.isEmpty ? .unavailable : .idle
        } catch { status = .failed }
    }
    func purchase(_ product: Product) async {
        guard !busy, Self.ids.contains(product.id) else { return }
        busy = true; status = .idle; defer { busy = false }
        do {
            switch try await product.purchase() {
            case .success(let result):
                guard case .verified(let transaction) = result, Self.ids.contains(transaction.productID) else { status = .failed; return }
                await refresh()
                await transaction.finish()
            case .pending: status = .pending
            case .userCancelled: break
            @unknown default: status = .failed
            }
        } catch { status = .failed }
    }
    func restore() async {
        guard !busy else { return }
        busy = true; defer { busy = false }
        do { try await AppStore.sync(); await refresh(); status = .restored }
        catch { status = .failed }
    }
}
