import SwiftUI

// MARK: - Product Card Component

/// Reusable product card used in the product list
struct ProductCard: View {
    let product: Product
    
    var body: some View {
        HStack(spacing: 14) {
            // Product image placeholder
            ProductImagePlaceholder(
                category: product.category,
                size: 80
            )
            
            // Product info
            VStack(alignment: .leading, spacing: 6) {
                Text(product.brand)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)
                    .tracking(0.5)
                
                Text(product.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                
                HStack(spacing: 12) {
                    // Rating
                    Label(product.ratingText, systemImage: "star.fill")
                        .font(.caption)
                        .foregroundColor(.orange)
                    
                    // Review count
                    Text("(\(product.reviewCount))")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text(product.formattedPrice)
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundColor(.accentColor)
                    
                    Spacer()
                    
                    CategoryBadge(category: product.category)
                }
            }
        }
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 2)
    }
}

// MARK: - Product Image Placeholder

/// Placeholder with category icon (used when no real image is available)
struct ProductImagePlaceholder: View {
    let category: ProductCategory
    let size: CGFloat
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(categoryGradient)
            
            Image(systemName: category.icon)
                .font(.system(size: size * 0.3))
                .foregroundColor(.white.opacity(0.9))
        }
        .frame(width: size, height: size)
    }
    
    private var categoryGradient: LinearGradient {
        let colors: [Color] = {
            switch category {
            case .cleanser: return [.blue.opacity(0.6), .cyan.opacity(0.8)]
            case .moisturizer: return [.teal.opacity(0.6), .mint.opacity(0.8)]
            case .serum: return [.purple.opacity(0.6), .pink.opacity(0.7)]
            case .sunscreen: return [.yellow.opacity(0.6), .orange.opacity(0.7)]
            case .mask: return [.green.opacity(0.5), .teal.opacity(0.7)]
            case .toner: return [.pink.opacity(0.5), .purple.opacity(0.6)]
            }
        }()
        return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}

// MARK: - Category Badge

/// Small pill-shaped badge showing product category
struct CategoryBadge: View {
    let category: ProductCategory
    
    var body: some View {
        Text(category.rawValue)
            .font(.caption2)
            .fontWeight(.medium)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.accentColor.opacity(0.12))
            .foregroundColor(.accentColor)
            .cornerRadius(8)
    }
}

// MARK: - Skin Type Badge

struct SkinTypeBadge: View {
    let skinType: SkinType
    
    var body: some View {
        Text(skinType.rawValue)
            .font(.caption)
            .fontWeight(.medium)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Color(.systemGray6))
            .cornerRadius(10)
    }
}

// MARK: - Loading View

/// Standardized loading state view
struct LoadingView: View {
    var message: String = "Loading..."
    
    var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
            
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Error View

/// Standardized error state view with retry action
struct ErrorView: View {
    let message: String
    let retryAction: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 48))
                .foregroundColor(.secondary)
            
            Text("Something went wrong")
                .font(.headline)
            
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: retryAction) {
                Label("Try Again", systemImage: "arrow.clockwise")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Empty State View

/// Standardized empty state view
struct EmptyStateView: View {
    var icon: String = "magnifyingglass"
    var title: String = "No results found"
    var message: String = "Try adjusting your search or filters."
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 44))
                .foregroundColor(.secondary.opacity(0.6))
            
            Text(title)
                .font(.headline)
            
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.accentColor)
                }
                .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Section Header

/// Reusable section header for detail views
struct SectionHeader: View {
    let title: String
    let icon: String
    
    var body: some View {
        Label(title, systemImage: icon)
            .font(.headline)
            .padding(.bottom, 4)
    }
}
