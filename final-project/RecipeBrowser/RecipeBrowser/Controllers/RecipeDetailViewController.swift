//
//  RecipeDetailViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import UIKit
import Kingfisher

final class RecipeDetailViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var photoImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var subtitleLabel: UILabel!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var ingredientsLabel: UILabel!
    @IBOutlet private weak var instructionsLabel: UILabel!
    @IBOutlet private weak var favoriteButton: UIButton!
    @IBOutlet private weak var startCookingButton: UIButton!
    @IBOutlet private weak var ratingLabel: UILabel!

    // MARK: - Properties
    var recipe: Recipe?   // set by the previous screen in prepare(for:sender:)
    private let service = RecipeService()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let recipe = recipe else { return }
        display(recipe)
        loadFullRecipe(id: recipe.id)
    }

    // MARK: - Loading
    // The list only has name and photo, so the detail screen loads the rest.
    private func loadFullRecipe(id: String) {
        activityIndicator.startAnimating()
        service.fetchRecipe(id: id) { [weak self] result in
            guard let self = self else { return }
            self.activityIndicator.stopAnimating()
            switch result {
            case .success(let fullRecipe):
                self.recipe = fullRecipe
                self.display(fullRecipe)
            case .failure:
                self.ingredientsLabel.text = "—"
                self.instructionsLabel.text = "Couldn't load the full recipe. Go back and try again."
            }
        }
    }

    // MARK: - UI
    private func display(_ recipe: Recipe) {
        nameLabel.text = recipe.name
        subtitleLabel.text = recipe.subtitle
        photoImageView.kf.setImage(with: recipe.imageURL)

        if recipe.ingredients.isEmpty {
            ingredientsLabel.text = "Loading…"
        } else {
            ingredientsLabel.text = "• " + recipe.ingredients.joined(separator: "\n• ")
        }
        instructionsLabel.text = recipe.instructions ?? "Loading…"
        updateFavoriteButton()
        startCookingButton.isHidden = !recipe.hasCookingSteps
    }

    private func updateFavoriteButton() {
        guard let recipe = recipe else { return }
        let isSaved = FavoritesStore.shared.contains(recipe)
        favoriteButton.configuration?.title = isSaved ? "Remove from Favorites" : "Add to Favorites"
    }

    // MARK: - Actions
    @IBAction private func favoriteTapped(_ sender: UIButton) {
        guard let recipe = recipe else { return }
        FavoritesStore.shared.toggle(recipe)
        updateFavoriteButton()
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard
            segue.identifier == "startCooking",
            let navigation = segue.destination as? UINavigationController,
            let cooking = navigation.topViewController as? CookingViewController,
            let recipe = recipe
        else { return }

        cooking.steps = recipe.cookingSteps
        cooking.recipeName = recipe.name
        cooking.onFinish = { [weak self] rating in
            self?.ratingLabel.isHidden = false
            self?.ratingLabel.text = "Your rating: " + String(repeating: "★", count: rating)
        }
    }
}
