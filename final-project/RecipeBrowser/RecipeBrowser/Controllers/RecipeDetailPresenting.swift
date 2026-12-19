//
//  RecipeDetailPresenting.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import UIKit

// Any screen that lists recipes and opens the detail screen.
protocol RecipeDetailPresenting {
    func recipe(at row: Int) -> Recipe
}

extension RecipeDetailPresenting {
    // Written once, used by both RecipeListViewController and FavoritesViewController.
    func passSelectedRecipe(to segue: UIStoryboardSegue, from tableView: UITableView) {
        guard
            segue.identifier == "showDetail",
            let detail = segue.destination as? RecipeDetailViewController,
            let indexPath = tableView.indexPathForSelectedRow
        else { return }
        detail.recipe = recipe(at: indexPath.row)
    }
}
