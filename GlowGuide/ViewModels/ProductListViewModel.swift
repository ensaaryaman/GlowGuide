import Foundation
import SwiftUI

// MARK: - Product List ViewModel

@MainActor
final class ProductListViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var state: LoadingState<[Product]> = .idle
    @Published var searchText: String = ""
    @Published var selectedCategory: ProductCategory? = nil
    @Published var selectedSkinType: SkinType? = nil
    
    // MARK: - Dependencies
    
    private let service: ProductServiceProtocol
    
    // MARK: - Computed Properties
    
    /// Filtered products based on search text, category, and skin type
    var filteredProducts: [Product] {
        guard let products = state.value else { return [] }
        
        var result = products
        
        // Filter by search text
        if !searchText.isEmpty {
            result = result.filter { product in
                product.name.localizedCaseInsensitiveContains(searchText) ||
                product.brand.localizedCaseInsensitiveContains(searchText) ||
                product.ingredients.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }
        
        // Filter by category
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        // Filter by skin type
        if let skinType = selectedSkinType {
            result = result.filter { $0.skinTypes.contains(skinType) }
        }
        
        return result
    }
    
    /// Check if any filters are active
    var hasActiveFilters: Bool {
        selectedCategory != nil || selectedSkinType != nil || !searchText.isEmpty
    }
    
    // MARK: - Init
    
    init(service: ProductServiceProtocol = ProductService.shared) {
        self.service = service
    }
    
    // MARK: - Actions
    
    /// Fetch products from the API
    func loadProducts() async {
        state = .loading
        
        do {
            let products = try await service.fetchProducts()
            state = .success(products)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
    
    /// Retry fetching after an error
    func retry() async {
        await loadProducts()
    }
    
    /// Clear all active filters
    func clearFilters() {
        searchText = ""
        selectedCategory = nil
        selectedSkinType = nil
    }
}
