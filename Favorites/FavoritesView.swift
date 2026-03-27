import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            List {
                if !viewModel.favoriteCities.isEmpty {
                    Section("Favorite Cities") {
                        ForEach(viewModel.favoriteCities) { city in
                            HStack {
                                Text(city.cityName)
                                Spacer()
                                Button {
                                    viewModel.toggleCityFavorite(city)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                            }
                        }
                    }
                }
                
                if !viewModel.favoriteHobbies.isEmpty {
                    Section("Favorite Hobbies") {
                        ForEach(viewModel.favoriteHobbies) { hobby in
                            HStack {
                                Text("\(hobby.hobbyIcon) \(hobby.hobbyName)")
                                Spacer()
                                Button {
                                    viewModel.toggleHobbyFavorite(hobby)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                            }
                        }
                    }
                }
                
                if !viewModel.favoriteBooks.isEmpty {
                    Section("Favorite Books") {
                        ForEach(viewModel.favoriteBooks) { book in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(book.bookTitle)
                                        .font(.headline)
                                    Text(book.bookAuthor)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Button {
                                    viewModel.toggleBookFavorite(book)
                                } label: {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.red)
                                }
                            }
                        }
                    }
                }
                
                if viewModel.favoriteCities.isEmpty &&
                    viewModel.favoriteHobbies.isEmpty &&
                    viewModel.favoriteBooks.isEmpty {
                    ContentUnavailableView("No Favorites Yet", systemImage: "heart.slash")
                }
            }
            .navigationTitle("My Favorites")
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(FavoritesViewModel())
}
