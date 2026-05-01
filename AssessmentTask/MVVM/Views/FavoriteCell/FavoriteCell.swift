//
//  FavoriteCell.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import UIKit

class FavoriteCell: UITableViewCell {
    // IBOutlets
    @IBOutlet weak var labelTitle: UILabel!
    @IBOutlet weak var labelDescription: UILabel!
    @IBOutlet weak var imageViewFavorite: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    // Populating favorite state posts
    func configure(with post: Post) {
        labelTitle.text = post.title.capitalized
        labelDescription.text = post.body
        imageViewFavorite.image = UIImage(systemName: post.isFavorite ? "heart.fill" : "heart")
        imageViewFavorite.tintColor = post.isFavorite ? .systemRed : .tertiaryLabel
    }
}

