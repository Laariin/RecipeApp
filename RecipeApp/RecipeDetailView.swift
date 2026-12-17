import SwiftUI

struct RecipeDetailView: View {
    @Binding var recipe: Recipe

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // Recipe image
                RecipeImage(recipe: recipe)
                    .frame(maxWidth: .infinity)
                    .frame(height: 240)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                // Name
                Text(recipe.name)
                    .font(.largeTitle)
                    .bold()

                // Favorite status indicator
                HStack {
                    Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(recipe.isFavorite ? .red : .gray)
                    Text(recipe.isFavorite ? "Favorite" : "Not a favorite")
                        .foregroundStyle(.secondary)
                }

                // Description
                Text(recipe.description)
                    .font(.body)
                    .foregroundStyle(.secondary)

                // Ingredients
                Text("Ingredients")
                    .font(.headline)

                VStack(alignment: .leading, spacing: 6) {
                    ForEach(recipe.ingredients, id: \.self) { item in
                        Text("• \(item)")
                    }
                }

                // Toggle button
                Button {
                    recipe.isFavorite.toggle()
                } label: {
                    Label(recipe.isFavorite ? "Remove from Favorites" : "Add to Favorites",
                          systemImage: recipe.isFavorite ? "heart.fill" : "heart")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.red)
                .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RecipeDetailView(recipe: .constant(
            Recipe(name: "Greek Salad",
                   description: "Fresh Mediterranean",
                   ingredients: ["Tomato", "Cucumber", "Feta", "Olives"],
                   imageName: "salad",
                   imageURL: "https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=600",
                   isFavorite: false)
        ))
    }
}
