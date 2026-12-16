//
//  RecipeService.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 17.12.2026.
//

import Foundation

enum RecipeServiceError: Error {
    case badURL
    case noData
}

// MARK: RecipeService
// All networking lives here. View controllers only call these methods

struct RecipeService {
    private let baseURL = "https://www.themealdb.com/api/json/v1/1/"
    
    /// Loads the list. "All" uses search, a category uses filter.
    func fetchRecipes(category: RecipeCategory, completion: @escaping (Result<[Recipe], Error>) -> Void) {
        let path: String
        switch category {
        case .all:
            path = "search.php?s="
        default:
            path = "filter.php?c=\(category.rawValue)"
        }
        
        request(path: path) { result in
            switch result {
            case .success(var recipes):
                if category != .all {
                    for index in recipes.indices {
                        recipes[index].category = category.rawValue
                    }
                }
                completion(.success(recipes))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    ///Loads one full recipe by id
    func fetchRecipe(id: String, completion: @escaping (Result<Recipe, Error>) -> Void) {
        request(path: "lookup.php?i=\(id)") { result in
            switch result {
            case .success(let recipes):
                if let recipe = recipes.first {
                    completion(.success(recipe))
                } else {
                    completion(.failure(RecipeServiceError.noData))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // MARK: Private
    private func request(path: String, completion: @escaping (Result<[Recipe], Error>) -> Void) {
        guard let url = URL(string: baseURL + path) else {
            completion(.failure(RecipeServiceError.badURL))
            return
        }
        URLSession.shared.dataTask(with: url) {data, _, error in
            DispatchQueue.main.async {
                if let error = error {
                    completion(.failure(error))
                    return
                }
                guard let data = data else {
                    completion(.failure(RecipeServiceError.noData))
                    return
                }
                do {
                    let response = try
                    JSONDecoder().decode(MealResponse.self, from: data)
                    completion(.success(response.meals ?? []))
                } catch {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
}
