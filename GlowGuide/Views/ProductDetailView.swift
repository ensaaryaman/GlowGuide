import SwiftUI

// MARK: - Product Detail View

struct ProductDetailView: View {
    
    @StateObject private var viewModel: ProductDetailViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(product: Product) {
        _viewModel = StateObject(wrappedValue: ProductDetailViewModel(product: product))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Hero image area
                heroSection
                
                // Product info
                VStack(alignment: .leading, spacing: 20) {
                    headerSection
                    ratingSection
                    
                    Divider()
                    
                    descriptionSection
                    
                    Divider()
                    
                    ingredientsSection
                    
                    Divider()
                    
                    skinTypeSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                favoriteButton
            }
        }
    }
    
    // MARK: - Hero Section
    
    private var heroSection: some View {
        ZStack(alignment: .bottomLeading) {
            ProductImagePlaceholder(
                category: viewModel.product.category,
                size: .infinity
            )
            .frame(height: 280)
            .clipped()
            
            // Gradient overlay
            LinearGradient(
                colors: [.clear, .black.opacity(0.3)],
                startPoint: .top,
                endPoint: .bottom
            )
            
            // Category badge on image
            CategoryBadge(category: viewModel.product.category)
                .padding(16)
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(viewModel.product.brand)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .textCase(.uppercase)
                .tracking(1)
            
            Text(viewModel.product.name)
                .font(.title2)
                .fontWeight(.bold)
            
            Text(viewModel.product.formattedPrice)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.accentColor)
        }
    }
    
    // MARK: - Rating Section
    
    private var ratingSection: some View {
        HStack(spacing: 4) {
            ForEach(Array(viewModel.ratingStars.enumerated()), id: \.offset) { _, star in
                Image(systemName: star.systemImage)
                    .foregroundColor(.orange)
                    .font(.subheadline)
            }
            
            Text(String(format: "%.1f", viewModel.product.rating))
                .font(.subheadline)
                .fontWeight(.semibold)
                .padding(.leading, 4)
            
            Text("(\(viewModel.product.reviewCount) reviews)")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    // MARK: - Description Section
    
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "Description", icon: "text.alignleft")
            
            Text(viewModel.product.description)
                .font(.body)
                .foregroundColor(.secondary)
                .lineSpacing(4)
        }
    }
    
    // MARK: - Ingredients Section
    
    private var ingredientsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(title: "Key Ingredients", icon: "leaf.fill")
            
            FlowLayout(spacing: 8) {
                ForEach(viewModel.displayedIngredients, id: \.self) { ingredient in
                    IngredientTag(name: ingredient)
                }
            }
            
            if viewModel.hasMoreIngredients {
                Button(action: { viewModel.toggleIngredients() }) {
                    Text("Show all \(viewModel.product.ingredients.count) ingredients")
                        .font(.caption)
                        .foregroundColor(.accentColor)
                }
            }
        }
    }
    
    // MARK: - Skin Type Section
    
    private var skinTypeSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(title: "Suitable For", icon: "person.crop.circle.badge.checkmark")
            
            HStack(spacing: 8) {
                ForEach(viewModel.product.skinTypes, id: \.self) { skinType in
                    SkinTypeBadge(skinType: skinType)
                }
            }
        }
    }
    
    // MARK: - Favorite Button
    
    private var favoriteButton: some View {
        Button(action: { viewModel.toggleFavorite() }) {
            Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                .foregroundColor(viewModel.isFavorite ? .red : .secondary)
                .font(.title3)
        }
    }
}

// MARK: - Ingredient Tag

struct IngredientTag: View {
    let name: String
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "leaf")
                .font(.caption2)
            Text(name)
                .font(.caption)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color.green.opacity(0.1))
        .foregroundColor(.green)
        .cornerRadius(10)
    }
}

// MARK: - Flow Layout (simple horizontal wrap)

/// A simple flow layout that wraps items to the next line
struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        return result.size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }
    
    private func computeLayout(proposal: ProposedViewSize, subviews: Subviews) -> (positions: [CGPoint], size: CGSize) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var lineHeight: CGFloat = 0
        var totalSize: CGSize = .zero
        
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            
            if currentX + size.width > maxWidth && currentX > 0 {
                currentX = 0
                currentY += lineHeight + spacing
                lineHeight = 0
            }
            
            positions.append(CGPoint(x: currentX, y: currentY))
            lineHeight = max(lineHeight, size.height)
            currentX += size.width + spacing
            totalSize.width = max(totalSize.width, currentX - spacing)
            totalSize.height = max(totalSize.height, currentY + lineHeight)
        }
        
        return (positions, totalSize)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        ProductDetailView(product: Product.mockProducts[0])
    }
}
