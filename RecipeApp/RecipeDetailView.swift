import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    let onToggle: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Large image loaded from Assets
                Image(recipe.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Text(recipe.name)
                    .font(.largeTitle)
                    .bold()

                // Favorite status indicator
                HStack {
                    Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(recipe.isFavorite ? .red : .gray)
                    Text(recipe.isFavorite ? "Saved to favorites" : "Not saved to favorites")
                        .foregroundStyle(.secondary)
                }

                Text(recipe.description)
                    .foregroundStyle(.secondary)

                Text("Ingredients")
                    .font(.headline)

                ForEach(recipe.ingredients, id: \.self) { item in
                    Text("• \(item)")
                }

                // Favorite toggle button
                Button {
                    onToggle()
                } label: {
                    Label(
                        recipe.isFavorite ? "Remove from Favorites" : "Add to Favorites",
                        systemImage: recipe.isFavorite ? "heart.fill" : "heart"
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.red)
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(
            recipe: Recipe(name: "Greek Salad", description: "Fresh Mediterranean", ingredients: ["Tomato", "Cucumber", "Feta", "Olives"], imageName: "salad", isFavorite: false),
            onToggle: {}
        )
    }
}
