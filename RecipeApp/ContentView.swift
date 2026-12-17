import SwiftUI

// MARK: - Recipe Model
struct Recipe: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let ingredients: [String]
    let imageName: String      // name of the image set in Assets.xcassets
    let imageURL: String       // online fallback, loaded with AsyncImage
    var isFavorite: Bool
}

// MARK: - Shared image view (Assets first, AsyncImage fallback)
struct RecipeImage: View {
    let recipe: Recipe

    var body: some View {
        if let uiImage = UIImage(named: recipe.imageName) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else {
            AsyncImage(url: URL(string: recipe.imageURL)) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.gray)
                default:
                    ProgressView()
                }
            }
        }
    }
}

// MARK: - Main List Screen
struct ContentView: View {
    @State private var searchText = ""

    @State private var recipes: [Recipe] = [
        Recipe(name: "Spaghetti Carbonara",
               description: "Classic Italian pasta",
               ingredients: ["Pasta", "Eggs", "Bacon", "Cheese"],
               imageName: "spaghetti",
               imageURL: "https://images.unsplash.com/photo-1588013273468-315fd88ea34c?w=600",
               isFavorite: true),
        Recipe(name: "Greek Salad",
               description: "Fresh Mediterranean",
               ingredients: ["Tomato", "Cucumber", "Feta", "Olives"],
               imageName: "salad",
               imageURL: "https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=600",
               isFavorite: false),
        Recipe(name: "Chicken Tikka Masala",
               description: "Creamy Indian curry",
               ingredients: ["Chicken", "Spices", "Cream", "Tomato"],
               imageName: "chicken",
               imageURL: "https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=600",
               isFavorite: true),
        Recipe(name: "Blueberry Pancakes",
               description: "Fluffy breakfast",
               ingredients: ["Flour", "Milk", "Eggs", "Blueberries"],
               imageName: "pancakes",
               imageURL: "https://images.unsplash.com/photo-1551782450-a2132b4ba21d?w=600",
               isFavorite: false),
        Recipe(name: "Miso Ramen",
               description: "Savory noodle soup",
               ingredients: ["Noodles", "Miso", "Broth", "Egg"],
               imageName: "ramen",
               imageURL: "https://images.unsplash.com/photo-1553621042-f6e147245754?w=600",
               isFavorite: false),
        Recipe(name: "Avocado Toast",
               description: "Simple brunch",
               ingredients: ["Bread", "Avocado", "Salt", "Lemon"],
               imageName: "toast",
               imageURL: "https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600",
               isFavorite: true)
    ]

    // Search filter: empty search shows everything
    private func matchesSearch(_ recipe: Recipe) -> Bool {
        searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(searchText)
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach($recipes) { $recipe in
                    if matchesSearch(recipe) {
                        NavigationLink {
                            RecipeDetailView(recipe: $recipe)
                        } label: {
                            RecipeRowView(recipe: $recipe)
                        }
                    }
                }
            }
            .navigationTitle("My Recipes")
            .searchable(text: $searchText,
                        placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "Search recipes")
        }
    }
}

#Preview {
    ContentView()
}
