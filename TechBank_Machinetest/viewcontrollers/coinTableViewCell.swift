//
//  coinTableViewCell.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 06/12/25.
//

import UIKit

class coinTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var tableviewimage: UIImageView!
    
    @IBOutlet weak var tableviewname: UILabel!
    
    
    @IBOutlet weak var tableviewval: UILabel!
    
    
    
    
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
