//
//  LandingScreenCollectionViewCell.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 03/12/25.
//

import UIKit

class LandingScreenCollectionViewCell: UICollectionViewCell {
    
    
    @IBOutlet weak var imagecollection: UIImageView!
    
   
    @IBOutlet weak var collectionname: UILabel!
    
    
    @IBOutlet weak var collectionprice: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imagecollection.clipsToBounds = true
        imagecollection.contentMode = .scaleAspectFill
    }

    
    
}
