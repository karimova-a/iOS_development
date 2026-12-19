//
//  FavoritesViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import UIKit

final class FavoritesViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var emptyLabel: UILabel!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
    }

    // Runs every time the tab opens, so new favorites show up.
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        updateEmptyState()
    }

    private func updateEmptyState() {
        emptyLabel.isHidden = !FavoritesStore.shared.recipes.isEmpty
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        passSelectedRecipe(to: segue, from: tableView)
    }
}

// MARK: - UITableViewDataSource
extension FavoritesViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        FavoritesStore.shared.recipes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: RecipeCell.reuseIdentifier,
                                                 for: indexPath) as! RecipeCell
        cell.configure(with: recipe(at: indexPath.row))
        return cell
    }

    // Swipe left to remove a favorite.
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        guard editingStyle == .delete else { return }
        FavoritesStore.shared.remove(at: indexPath.row)
        tableView.deleteRows(at: [indexPath], with: .automatic)
        updateEmptyState()
    }
}

// MARK: - RecipeDetailPresenting
extension FavoritesViewController: RecipeDetailPresenting {
    func recipe(at row: Int) -> Recipe {
        FavoritesStore.shared.recipes[row]
    }
}
