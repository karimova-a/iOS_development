//
//  RecipeCell.swift
//  RecipeBrowser
//
//  Created by Aigerim Karimova on 17.12.2026.
//

import UIKit
import Kingfisher


final class RecipeCell: UITableViewCell {
    
    static let reuseIdentifier = "RecipeCell"
    
    // MARK: - Outlets
    @IBOutlet private weak var photoImageView: UIImageView!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var categoryLabel: UILabel!
    
    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        photoImageView.layer.cornerRadius = 8
    }
    
    // A reused cell may still be downloading the image of an old row.

    override func prepareForReuse() {
        super.prepareForReuse()
        photoImageView.kf.cancelDownloadTask()
        photoImageView.image = nil
    }
    
    // MARK: - Configure
    func configure(with recipe: Recipe) {
        nameLabel.text = recipe.name
        categoryLabel.text = recipe.category ?? "Recipe"
        photoImageView.kf.setImage(with: recipe.imageURL, placeholder: UIImage(systemName: "photo"))
    }
}


