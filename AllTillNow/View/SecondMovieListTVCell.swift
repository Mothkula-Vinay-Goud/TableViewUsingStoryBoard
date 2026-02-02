//
//  SecondMovieListTVCell.swift
//  AllTillNow
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class SecondMovieListTVCell: UITableViewCell {

    @IBOutlet weak var newMovieTitle: UILabel!
    @IBOutlet weak var newScore: UILabel!
    @IBOutlet weak var newYear: UILabel!
    @IBOutlet weak var newImage: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
