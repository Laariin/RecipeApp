import SwiftUI

struct RecipeRowView: View {
    let recipe: Recipe
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail loaded from Assets
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.name)
                    .font(.headline)
                Text(recipe.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Favorite toggle using the callback
            Button {
                onToggle()
            } label: {
                Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(recipe.isFavorite ? .red : .gray)
                    .font(.title3)
            }
            .buttonStyle(.borderless)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        RecipeRowView(
            recipe: Recipe(name: "Spaghetti Carbonara", description: "Classic Italian pasta", ingredients: ["Pasta", "Eggs", "Bacon", "Cheese"], imageName: "spaghetti", isFavorite: true),
            onToggle: {}
        )
    }
}
