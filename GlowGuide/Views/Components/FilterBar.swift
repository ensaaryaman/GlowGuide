import SwiftUI

// MARK: - Filter Bar

/// Horizontal scrollable filter bar for category and skin type selection
struct FilterBar: View {
    @Binding var selectedCategory: ProductCategory?
    @Binding var selectedSkinType: SkinType?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Category filter row
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        title: "All",
                        isSelected: selectedCategory == nil,
                        action: { selectedCategory = nil }
                    )
                    
                    ForEach(ProductCategory.allCases, id: \.self) { category in
                        FilterChip(
                            title: category.rawValue,
                            icon: category.icon,
                            isSelected: selectedCategory == category,
                            action: {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selectedCategory = selectedCategory == category ? nil : category
                                }
                            }
                        )
                    }
                }
                .padding(.horizontal, 16)
            }
            
            // Skin type filter row
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    Text("Skin:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    ForEach(SkinType.allCases, id: \.self) { skinType in
                        FilterChip(
                            title: skinType.rawValue,
                            isSelected: selectedSkinType == skinType,
                            isSmall: true,
                            action: {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selectedSkinType = selectedSkinType == skinType ? nil : skinType
                                }
                            }
                        )
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }
}

// MARK: - Filter Chip

/// Individual filter chip button
struct FilterChip: View {
    let title: String
    var icon: String? = nil
    let isSelected: Bool
    var isSmall: Bool = false
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.caption2)
                }
                Text(title)
                    .font(isSmall ? .caption : .caption)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .padding(.horizontal, isSmall ? 10 : 12)
            .padding(.vertical, isSmall ? 6 : 8)
            .background(isSelected ? Color.accentColor : Color(.systemGray6))
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
        .buttonStyle(.plain)
    }
}
