//
//  FavoritesStore.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import Foundation

// MARK: - FavoritesStore
// A class, not a struct: the Recipes tab and the Favorites tab
// must share ONE list (identity). A struct would be copied.
final class FavoritesStore {

    static let shared = FavoritesStore()

    private let storageKey = "favoriteRecipes"
    private(set) var recipes: [Recipe] = []

    private init() {
        load()
    }

    // MARK: - Public
    func contains(_ recipe: Recipe) -> Bool {
        recipes.contains { $0.id == recipe.id }
    }

    func toggle(_ recipe: Recipe) {
        if contains(recipe) {
            recipes.removeAll { $0.id == recipe.id }
        } else {
            recipes.append(recipe)
        }
        save()
    }

    func remove(at index: Int) {
        recipes.remove(at: index)
        save()
    }

    // MARK: - Saving (so favorites survive closing the app)
    private func save() {
        guard let data = try? JSONEncoder().encode(recipes) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let saved = try? JSONDecoder().decode([Recipe].self, from: data)
        else { return }
        recipes = saved
    }
}
