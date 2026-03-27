import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            List {
                Section("Cities") {
                    ForEach(viewModel.cities) { city in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(city.cityName)
                                    .font(.headline)
                                Text(city.cityImage)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Button {
                                viewModel.toggleCityFavorite(city)
                            } label: {
                                Image(systemName: city.isFavorite ? "heart.fill" : "heart")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
                
                Section("Hobbies") {
                    ForEach(viewModel.hobbies) { hobby in
                        HStack {
                            Text("\(hobby.hobbyIcon) \(hobby.hobbyName)")
                            
                            Spacer()
                            
                            Button {
                                viewModel.toggleHobbyFavorite(hobby)
                            } label: {
                                Image(systemName: hobby.isFavorite ? "heart.fill" : "heart")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
                
                Section("Books") {
                    ForEach(viewModel.books) { book in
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
                                Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(FavoritesViewModel())
}
