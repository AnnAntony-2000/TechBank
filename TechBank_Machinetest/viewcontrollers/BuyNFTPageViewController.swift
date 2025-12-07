//
//  BuyNFTPageViewController.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 05/12/25.
//

import UIKit

class BuyNFTPageViewController: UIViewController {
    
    
    var nftImageUrl: String?
        var nftTitleText: String?
        var nftAuthorText: String?
        var nftPriceText: String?
        var nftDescriptionText: String?
    var nftID: String?
      var nftAvailable: Bool?
      var alreadyOwned: Bool?
      var nftPriceValue: Double?
      var walletBalance: Double?
    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var descriptionTextView: UITextView!
    
    @IBOutlet weak var ItemNameLabel: UILabel!
    
    @IBOutlet weak var ItemTypeLabel: UILabel!
    
    
    @IBOutlet weak var buyPriceLabel: UILabel!
    
    
    @IBOutlet weak var backbtn: UINavigationItem!
    
    
    @IBOutlet weak var backbutton: UIBarButtonItem!
    
    
    @IBAction func backbuttonaction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)

    }
    
    @IBAction func createneftbutton(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(
                   withIdentifier: "BuyNFTPage2ViewController"
               ) as! BuyNFTPage2ViewController

            vc.modalPresentationStyle = .overCurrentContext
            vc.modalTransitionStyle = .crossDissolve

            // UI data
            vc.nftImageUrl = nftImageUrl
            vc.nftTitleText = nftTitleText
            vc.nftAuthorText = nftAuthorText
            vc.nftPriceText = nftPriceText

            // REQUIRED purchase logic data
            vc.nftID = nftID
            vc.nftAvailable = nftAvailable
            vc.alreadyOwned = alreadyOwned
            vc.nftPrice = nftPriceValue
            vc.walletBalance = walletBalance

            present(vc, animated: true)
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        ItemNameLabel.text = nftTitleText
                ItemTypeLabel.text = nftAuthorText
                buyPriceLabel.text = nftPriceText
                descriptionTextView.text = nftDescriptionText

        if let url = nftImageUrl {
                    imageView.loadImage(from: url)
                }

        // Do any additional setup after loading the view.
    }
    

   

}
