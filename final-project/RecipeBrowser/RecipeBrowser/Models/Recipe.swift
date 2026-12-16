//
//  Recipe.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 08.12.2026.
//

import Foundation

// MARK: - API response
// TheMealDB wraps every list in {"meals": [...]} and sends null when nothing is found
struct MealResponse: Codable {
    let meals: [Recipe]?
}

// MARK: - Recipe
struct Recipe: Codable {
    let id: String
    let name: String
    let imageURLString: String
    var category: String?
    let area: String?
    let instructions: String?
    var ingredients: [String] = []
    
    // API's name differ, so CodingKeys match them
    enum CodingKeys: String, CodingKey {
        case id = "idMeal"
        case name = "strMeal"
        case imageURlString = "strMealThumb"
        case category = "strCategory"
        case area = "strArea"
        case instructions = "strInstructions"
        case ingredients
    }
    
    // MARK: - Computed properties
    var imageURL: URL? {
        URL(string: imageURLString)
    }
    
    /// "Chicken • Indian", or known parts
    var subtitle: String {
        switch (category, area) {
        case let (category?, area?): return "\(category) • \(area)"
        case let (category?, nil): return category
        case let (nil, area?): return area
        case (nil, nil): return ""
        }
    }
    
    // MARK: - Decoding
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        imageURLString = try container.decode(String.self, forKey: .imageURlString)
        category = try container.decodeIfPresent(String.self, forKey: .category)
        area = try container.decodeIfPresent(String.self, forKey: .area)
        instructions = try container.decodeIfPresent(String.self, forKey: .instructions)
        
        //The API sends ingredients as 20 numbered fields:
        //strIngredient1...strIngredient20 and strMeasure1...strMeasure20.
        let numbered = try decoder.container (keyedBy: NumberedKey.self)
        var list: [String] = []
        for number in 1...20 {
            guard
                let ingredientKey = NumberedKey(stringValue: "strIngredient\(number)"),
                let measureKey = NumberedKey(stringValue: "strMeasure\(number)"),
                let ingredient = try numbered.decodeIfPresent(String.self, forKey: ingredientKey),
                !ingredient.trimmingCharacters(in: .whitespaces).isEmpty
            else { continue }
            let measure = (try numbered.decodeIfPresent(String.self, forKey: measureKey) ?? "")
                .trimmingCharacters(in: .whitespaces)
            list.append(measure.isEmpty ? ingredient: "\(ingredient) - \(measure)")
        }
        if list.isEmpty {
            ingredients = try container.decodeIfPresent([String].self, forKey: .ingredients) ?? []
        } else {
            ingredients = list
        }
    }
    
    //Mark - ENcoding
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(imageURLString, forKey: .imageURlString)
        try container.encodeIfPresent(category, forKey: .category)
        try container.encodeIfPresent(area, forKey: .area)
        try container.encodeIfPresent(instructions, forKey: .instructions)
        try container.encode(ingredients, forKey: .ingredients)
    }
}

// A coding key built from any text at runtime (strIngredient1)
private struct NumberedKey: CodingKey {
    let stringValue: String
    let intValue: Int? = nil
    
    init?(stringValue: String) {
        self.stringValue = stringValue
    }
    
    init?(intValue: Int) {
        return nil
    }
}

