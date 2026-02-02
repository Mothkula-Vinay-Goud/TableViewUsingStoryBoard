//
//  movieListTVCell.swift
//  AllTillNow
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class movieListTVCell: UITableViewCell {

    @IBOutlet weak var custommovieImage: UIImageView!
    @IBOutlet weak var custommovieTitle: UILabel!
    @IBOutlet weak var custommovieScore: UILabel!
    @IBOutlet weak var custommovieYear: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func sendData(_ movie: MovieDetails){
        custommovieTitle.text = movie.movieName
        custommovieScore.text = "\(movie.movieScore ?? "") Popularity:" 
        custommovieYear.text = movie.movieYear
        custommovieImage.image = UIImage(systemName: movie.movieImage ?? "film")
        
    }

}
