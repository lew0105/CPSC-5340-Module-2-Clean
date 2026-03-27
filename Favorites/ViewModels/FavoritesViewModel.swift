//
// FavoritesViewModel.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.
//

import Foundation
import SwiftUI

struct CityModel: Identifiable, Codable, Hashable {
    let id: Int
    let cityName: String
    let cityImage: String
    var isFavorite: Bool
}

struct HobbyModel: Identifiable, Codable, Hashable {
    let id: Int
    let hobbyName: String
    let hobbyIcon: String
    var isFavorite: Bool
}

struct BookModel: Identifiable, Codable, Hashable {
    let id: Int
    let bookTitle: String
    let bookAuthor: String
    var isFavorite: Bool
}

class FavoritesViewModel: ObservableObject {
    
    @Published var cities: [CityModel] = sampleCities
    @Published var hobbies: [HobbyModel] = sampleHobbies
    @Published var books: [BookModel] = sampleBooks
    
    private let citiesKey = "favoriteCities"
    private let hobbiesKey = "favoriteHobbies"
    private let booksKey = "favoriteBooks"
    
    init() {
        loadFavorites()
    }
    
    var favoriteCities: [CityModel] {
        cities.filter { $0.isFavorite }
    }
    
    var favoriteHobbies: [HobbyModel] {
        hobbies.filter { $0.isFavorite }
    }
    
    var favoriteBooks: [BookModel] {
        books.filter { $0.isFavorite }
    }
    
    func toggleCityFavorite(_ city: CityModel) {
        if let index = cities.firstIndex(where: { $0.id == city.id }) {
            cities[index].isFavorite.toggle()
            saveFavorites()
        }
    }
    
    func toggleHobbyFavorite(_ hobby: HobbyModel) {
        if let index = hobbies.firstIndex(where: { $0.id == hobby.id }) {
            hobbies[index].isFavorite.toggle()
            saveFavorites()
        }
    }
    
    func toggleBookFavorite(_ book: BookModel) {
        if let index = books.firstIndex(where: { $0.id == book.id }) {
            books[index].isFavorite.toggle()
            saveFavorites()
        }
    }
    
    private func saveFavorites() {
        if let encodedCities = try? JSONEncoder().encode(cities) {
            UserDefaults.standard.set(encodedCities, forKey: citiesKey)
        }
        
        if let encodedHobbies = try? JSONEncoder().encode(hobbies) {
            UserDefaults.standard.set(encodedHobbies, forKey: hobbiesKey)
        }
        
        if let encodedBooks = try? JSONEncoder().encode(books) {
            UserDefaults.standard.set(encodedBooks, forKey: booksKey)
        }
    }
    
    private func loadFavorites() {
        if let savedCities = UserDefaults.standard.data(forKey: citiesKey),
           let decodedCities = try? JSONDecoder().decode([CityModel].self, from: savedCities) {
            cities = decodedCities
        }
        
        if let savedHobbies = UserDefaults.standard.data(forKey: hobbiesKey),
           let decodedHobbies = try? JSONDecoder().decode([HobbyModel].self, from: savedHobbies) {
            hobbies = decodedHobbies
        }
        
        if let savedBooks = UserDefaults.standard.data(forKey: booksKey),
           let decodedBooks = try? JSONDecoder().decode([BookModel].self, from: savedBooks) {
            books = decodedBooks
        }
    }
}

let sampleCities: [CityModel] = [
    CityModel(id: 1, cityName: "Cape Town", cityImage: "capetown", isFavorite: false),
    CityModel(id: 2, cityName: "Copenhagen", cityImage: "copenhagen", isFavorite: false),
    CityModel(id: 3, cityName: "Lisbon", cityImage: "lisbon", isFavorite: false),
    CityModel(id: 4, cityName: "Reykjavik", cityImage: "reykjavik", isFavorite: false),
    CityModel(id: 5, cityName: "Warsaw", cityImage: "warsaw", isFavorite: false),
    CityModel(id: 6, cityName: "London", cityImage: "london", isFavorite: false),
    CityModel(id: 7, cityName: "Monaco", cityImage: "monaco", isFavorite: false),
    CityModel(id: 8, cityName: "Amsterdam", cityImage: "amsterdam", isFavorite: false),
    CityModel(id: 9, cityName: "Los Angeles", cityImage: "losangeles", isFavorite: false)
]

let sampleHobbies: [HobbyModel] = [
    HobbyModel(id: 1, hobbyName: "Painting", hobbyIcon: "🎨", isFavorite: false),
    HobbyModel(id: 2, hobbyName: "Photography", hobbyIcon: "📷", isFavorite: false),
    HobbyModel(id: 3, hobbyName: "Guitar", hobbyIcon: "🎸", isFavorite: false),
    HobbyModel(id: 4, hobbyName: "Yoga", hobbyIcon: "🧘‍♀️", isFavorite: false),
    HobbyModel(id: 5, hobbyName: "Gardening", hobbyIcon: "🪴", isFavorite: false),
    HobbyModel(id: 6, hobbyName: "Cooking", hobbyIcon: "🍳", isFavorite: false),
    HobbyModel(id: 7, hobbyName: "Hiking", hobbyIcon: "🥾", isFavorite: false),
    HobbyModel(id: 8, hobbyName: "Writing", hobbyIcon: "✍️", isFavorite: false),
    HobbyModel(id: 9, hobbyName: "Dancing", hobbyIcon: "💃", isFavorite: false),
    HobbyModel(id: 10, hobbyName: "Knitting", hobbyIcon: "🧶", isFavorite: false),
    HobbyModel(id: 11, hobbyName: "Gaming", hobbyIcon: "🎮", isFavorite: false),
    HobbyModel(id: 12, hobbyName: "Calligraphy", hobbyIcon: "✒️", isFavorite: false)
]

let sampleBooks: [BookModel] = [
    BookModel(id: 1, bookTitle: "To Kill a Mockingbird", bookAuthor: "Harper Lee", isFavorite: false),
    BookModel(id: 2, bookTitle: "1984", bookAuthor: "George Orwell", isFavorite: false),
    BookModel(id: 3, bookTitle: "Pride and Prejudice", bookAuthor: "Jane Austen", isFavorite: false),
    BookModel(id: 4, bookTitle: "The Great Gatsby", bookAuthor: "F. Scott Fitzgerald", isFavorite: false),
    BookModel(id: 5, bookTitle: "The Catcher in the Rye", bookAuthor: "J.D. Salinger", isFavorite: false),
    BookModel(id: 6, bookTitle: "The Hobbit", bookAuthor: "J.R.R. Tolkien", isFavorite: false),
    BookModel(id: 7, bookTitle: "Fahrenheit 451", bookAuthor: "Ray Bradbury", isFavorite: false),
    BookModel(id: 8, bookTitle: "Jane Eyre", bookAuthor: "Charlotte Brontë", isFavorite: false),
    BookModel(id: 9, bookTitle: "The Alchemist", bookAuthor: "Paulo Coelho", isFavorite: false),
    BookModel(id: 10, bookTitle: "The Book Thief", bookAuthor: "Markus Zusak", isFavorite: false),
    BookModel(id: 11, bookTitle: "Moby-Dick", bookAuthor: "Herman Melville", isFavorite: false),
    BookModel(id: 12, bookTitle: "Crime and Punishment", bookAuthor: "Fyodor Dostoevsky", isFavorite: false)
]
