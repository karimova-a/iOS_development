//
//  ViewController.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 08.12.2026.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        RecipeService().fetchRecipes(category: .seafood) { result in print(result) }
    }


}

