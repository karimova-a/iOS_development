//
//  RecipeListViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 17.12.2026.
//

import UIKit

final class RecipeListViewController: UIViewController {
    
    // Outlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var loadingView: UIStackView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var errorView: UIStackView!
    @IBOutlet private weak var errorMessageLabel: UILabel!
    
    //Properties
    private let service = RecipeService()
    private var recipes: [Recipe] = []
    private var selectedCategory: RecipeCategory = .all
    private var sortOrder: SortOrder = .aToZ
    
    private var state: LoadState = .loading {
        didSet { updateUI() }
    }
    
    //Lifecucle
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        loadRecipes()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let indexPath = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: indexPath, animated: true)
        }
    }
    
    //Mark - Loading
    private func loadRecipes() {
        state = .loading
        service.fetchRecipes(category: selectedCategory) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let recipes) where recipes.isEmpty:
                self.state = .failed("No recipes found in this category.")
            case .success(let recipes):
                self.recipes = self.sortOrder.sorted(recipes)
                self.state = .loaded
            case .failure:
                self.state = .failed("Check your internet connection and try again.")
            }
        }
    }
    
    private func updateUI() {
        switch state {
        case .loading:
            activityIndicator.startAnimating()
            loadingView.isHidden = false
            errorView.isHidden = true
            tableView.isHidden = true
        case .loaded:
            activityIndicator.stopAnimating()
            loadingView.isHidden = true
            errorView.isHidden = true
            tableView.isHidden = false
            tableView.reloadData()
        case .failed(let message):
            activityIndicator.stopAnimating()
            loadingView.isHidden = true
            errorMessageLabel.text = message
            errorView.isHidden = false
            tableView.isHidden = true
        }
    }
    // MARK: - Actions
    @IBAction private func retryTapped(_ sender:UIButton){
        loadRecipes()
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showFilter",
            let navigation = segue.destination as? UINavigationController,
            let filter = navigation.topViewController as? FilterViewController {
            // Data forward: the current choices.
            filter.delegate = self
            filter.selectedCategory = selectedCategory
            filter.sortOrder = sortOrder
        } else {
            passSelectedRecipe(to: segue, from: tableView)
        }
    }
}
    //Mark: - UItableViewDataSource
extension RecipeListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        recipes.count
    }
        
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: RecipeCell.reuseIdentifier, for: indexPath) as! RecipeCell
        cell.configure(with: recipes[indexPath.row])
        return cell
    }
}

// MARK: - RecipeDetailPresenting
extension RecipeListViewController: RecipeDetailPresenting {
    func recipe(at row: Int) -> Recipe {
        recipes[row]
    }
}

// MARK: - FilterViewControllerDelegate
// Data back: the filter screen calls this when the user taps Apply.
extension RecipeListViewController: FilterViewControllerDelegate {
    func filterViewController(_ controller: FilterViewController,
                              didSelect category: RecipeCategory,
                              sortOrder: SortOrder) {
        self.sortOrder = sortOrder
        navigationItem.title = category == .all ? "Recipes" : category.rawValue

        if category == selectedCategory {
            recipes = sortOrder.sorted(recipes)   // same data, new order
            tableView.reloadData()
        } else {
            selectedCategory = category
            loadRecipes()                         // new category: load again
        }
    }
}

    
    

