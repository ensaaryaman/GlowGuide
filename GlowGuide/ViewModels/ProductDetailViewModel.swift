import Foundation
import SwiftUI

// MARK: - Product Detail ViewModel

@MainActor
final class ProductDetailViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var product: Product
    @Published var isFavorite: Bool
    @Published var showAllIngredients: Bool = false
    
    // MARK: - Computed Properties
    
    /// Ingredients to display (limited or full list)
    var displayedIngredients: [String] {
        if showAllIngredients || product.ingredients.count <= 3 {
            return product.ingredients
        }
        return Array(product.ingredients.prefix(3))
    }
    
    /// Whether there are more ingredients to show
    var hasMoreIngredients: Bool {
        product.ingredients.count > 3 && !showAllIngredients
    }
    
    /// Rating stars as an array for visual display
    var ratingStars: [StarType] {
        let fullStars = Int(product.rating)
        let hasHalfStar = product.rating - Double(fullStars) >= 0.5
        let emptyStars = 5 - fullStars - (hasHalfStar ? 1 : 0)
        
        var stars: [StarType] = []
        stars.append(contentsOf: Array(repeating: .full, count: fullStars))
        if hasHalfStar { stars.append(.half) }
        stars.append(contentsOf: Array(repeating: .empty, count: emptyStars))
        return stars
    }
    
    // MARK: - Init
    
    init(product: Product) {
        self.product = product
        self.isFavorite = product.isFavorite
    }
    
    // MARK: - Actions
    
    func toggleFavorite() {
        isFavorite.toggle()
        // In production: persist to backend or local storage
    }
    
    func toggleIngredients() {
        withAnimation(.easeInOut(duration: 0.3)) {
            showAllIngredients.toggle()
        }
    }
}

// MARK: - Star Type

enum StarType {
    case full, half, empty
    
    var systemImage: String {
        switch self {
        case .full: return "star.fill"
        case .half: return "star.leadinghalf.filled"
        case .empty: return "star"
        }
    }
}
