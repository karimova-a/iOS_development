//
//  FinishViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 19.12.2026.
//

import UIKit

final class FinishViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var messageLabel: UILabel!
    @IBOutlet private var starButtons: [UIButton]!

    // MARK: - Properties
    var recipeName = ""
    var onFinish: ((Int) -> Void)?   // closure: sends the rating back
    private var rating = 0

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        messageLabel.text = "You cooked \(recipeName)."
    }

    // MARK: - Actions
    @IBAction private func starTapped(_ sender: UIButton) {
        rating = sender.tag
        for button in starButtons {
            let name = button.tag <= rating ? "star.fill" : "star"
            button.configuration?.image = UIImage(systemName: name)
        }
    }

    @IBAction private func finishTapped(_ sender: UIButton) {
        onFinish?(rating)
        dismiss(animated: true)   // closes the whole cooking modal
    }
}
