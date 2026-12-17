import SwiftUI

struct RecipeRowView: View {
    @Binding var recipe: Recipe

    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail (Assets, or AsyncImage fallback)
            RecipeImage(recipe: recipe)
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Name + description
            VStack(alignment: .leading, spacing: 4) {
                Text(recipe.name)
                    .font(.headline)
                Text(recipe.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Favorite toggle
            Button {
                recipe.isFavorite.toggle()
            } label: {
                Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(recipe.isFavorite ? .red : .gray)
                    .font(.title3)
            }
            .buttonStyle(.borderless) // tap the heart without opening the detail screen
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        RecipeRowView(recipe: .constant(
            Recipe(name: "Spaghetti Carbonara",
                   description: "Classic Italian pasta",
                   ingredients: ["Pasta", "Eggs", "Bacon", "Cheese"],
                   imageName: "spaghetti",
                   imageURL: "https://images.unsplash.com/photo-1588013273468-315fd88ea34c?w=600",
                   isFavorite: true)
        ))
    }
}
