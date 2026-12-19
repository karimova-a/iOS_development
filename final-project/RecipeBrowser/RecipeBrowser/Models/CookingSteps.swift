//
//  CookingSteps.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import Foundation

// TheMealDB only has one long instruction text, so I wrote my own steps
// for a few meals. Key = the meal's id (idMeal), value = steps in order.
extension Recipe {
    private static let stepsByMealID: [String: [String]] = [
        "52814": [
            "Chop the onion and garlic.",
            "Fry them in oil over medium heat until soft, about 5 minutes.",
            "Add the curry powder and stir for 1 minute.",
            "Add the chicken and simmer for 20 minutes."
        ],
        "52973": [
            "Heat the oil in a large pot.",
            "Drain the soaked chickpeas and add them to the pot together with the vegetable stock.",
            "Bring to the boil, then reduce the heat and cover.",
            "Simmer for 30 minutes."
        ],
        "52777": [
            "Bring a large saucepan of salted water to the boil",
            "Add the pasta, stir once and cook for about 10 minutes or as directed on the packet.",
            "Slice the olives. Wash the basil.",
            "When the pasta is ready, drain into a colander and run cold water over it to cool it quickly."
        ],
        "52858": [
            "Position an oven shelf in the middle of the oven.",
            "For the crust, melt the butter in a medium pan.",
            "Stir in the biscuit crumbs and sugar so the mixture is evenly moistened.",
            "Press the mixture into the bottom of the pan and bake for 10 minutes.",
            "Cool on a wire rack while preparing the filling."
        ],
        "53330": [
            "Preheat the oven to 200",
            "Cut the bacon or chorizo into medium pieces and the paprika into strips.",
            "Spread a little tomato sauce and mozzarella cheese on each portion of cassava.",
            "Add the bacon or chorizo, corn, turkey ham, some olives and paprika.",
            "Bake for 7 to 10 minutes.",
            "Remove from the oven and enjoy."
        ]
            
    ]

    var cookingSteps: [String] {
        Recipe.stepsByMealID[id] ?? []
    }

    var hasCookingSteps: Bool {
        !cookingSteps.isEmpty
    }
}
