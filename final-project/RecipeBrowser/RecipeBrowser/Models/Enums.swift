//
//  Enums.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 17.12.2026.
//

import Foundation

// MARK: - Screen state of the recipe list

enum LoadState {
    case loading
    case loaded
    case failed(String)
}

// MARK: - Categories shown on the filter screen

enum RecipeCategory: String, CaseIterable {
    case all = "ALL"
    case beef = "Beef"
    case chicken = "Chicken"
    case dessert = "Dessert"
    case pasta = "Pasta"
    case seafood = "Seafood"
    case vegetarian = "Vegetarian"
}

// MARK - Sort order

enum SortOrder: Int {
    case aToZ = 0
    case zToA = 1
    
    func sorted(_ recipes: [Recipe]) -> [Recipe] {
        switch self {
        case .aToZ: return recipes.sorted { $0.name < $1.name }
        case .zToA: return recipes.sorted { $0.name < $1.name }
        }
    }
}
