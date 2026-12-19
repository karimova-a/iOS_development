//
//  FilterViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import UIKit

// MARK: - Delegate protocol (designed by me)
// The filter screen does not know who opened it. It just tells its delegate
// what the user picked. AnyObject so the delegate can be weak.
protocol FilterViewControllerDelegate: AnyObject {
    func filterViewController(_ controller: FilterViewController,
                              didSelect category: RecipeCategory,
                              sortOrder: SortOrder)
}

final class FilterViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var sortControl: UISegmentedControl!
    @IBOutlet private weak var tableView: UITableView!

    // MARK: - Properties
    weak var delegate: FilterViewControllerDelegate?   // weak: avoids a retain cycle
    var selectedCategory: RecipeCategory = .all        // passed in by the list
    var sortOrder: SortOrder = .aToZ                   // passed in by the list
    private let categories = RecipeCategory.allCases

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        sortControl.selectedSegmentIndex = sortOrder.rawValue
    }

    // MARK: - Actions
    @IBAction private func sortChanged(_ sender: UISegmentedControl) {
        sortOrder = SortOrder(rawValue: sender.selectedSegmentIndex) ?? .aToZ
    }

    @IBAction private func cancelTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }

    @IBAction private func resetTapped(_ sender: UIBarButtonItem) {
        selectedCategory = .all
        sortOrder = .aToZ
        sortControl.selectedSegmentIndex = sortOrder.rawValue
        tableView.reloadData()
    }

    @IBAction private func applyTapped(_ sender: UIButton) {
        delegate?.filterViewController(self, didSelect: selectedCategory, sortOrder: sortOrder)
        dismiss(animated: true)
    }
}

// MARK: - UITableViewDataSource
extension FilterViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        categories.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryCell", for: indexPath)
        let category = categories[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = category.rawValue
        cell.contentConfiguration = content
        cell.accessoryType = category == selectedCategory ? .checkmark : .none
        return cell
    }
}

// MARK: - UITableViewDelegate
extension FilterViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedCategory = categories[indexPath.row]
        tableView.reloadData()
    }
}
