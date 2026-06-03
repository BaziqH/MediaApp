//
//  HomePageTVuSectionCell.swift
//  MediaApp
//
//  Created by Baziq Hameed on 26/03/2026.
//

import UIKit

class HomePageTVuSectionCell: UITableViewCell {

    
    @IBOutlet weak var sectionName: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(section: String){
        
        sectionName.text = section
        
    }
    
}
