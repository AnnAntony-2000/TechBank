//
//  BuyNFTPage2ViewController.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 05/12/25.
//

import UIKit

class BuyNFTPage2ViewController: UIViewController {
    
    
    
    @IBOutlet weak var viewneft1: UIView!
    
    @IBOutlet weak var view1: UIView!
    
    @IBOutlet weak var confirmpurchaselbl: UILabel!
    
    
    @IBOutlet weak var closeimgvw: UIImageView!
    
    
    @IBOutlet weak var dividerview: UIView!
    
    
    @IBOutlet weak var cardimageview: UIImageView!
    
    
    @IBOutlet weak var namelabel: UILabel!
    
    
    @IBOutlet weak var typelabel: UILabel!
    
    
    
    @IBOutlet weak var divider2view: UIImageView!
    
    @IBOutlet weak var buyingprice: UILabel!
    
    
    @IBOutlet weak var pricelabel: UILabel!
    
    @IBOutlet weak var divider3view: UIImageView!
    
    @IBOutlet weak var walletbalancelabel: UILabel!
    
    @IBOutlet weak var walletlabel: UILabel!
    
    
    @IBOutlet weak var divider4view: UIImageView!
    
    
    @IBOutlet weak var buynftbutton: UIButton!
    
    
    @IBOutlet weak var buyneftbutton1: UIButton!
    
    
    
    @IBOutlet weak var view2: UIView!
    
    @IBOutlet weak var tickimageview: UIImageView!
    
    @IBOutlet weak var purchasesuccesslabel: UILabel!
    
    @IBOutlet weak var closebutton: UIButton!
    
    
    
    @IBAction func closebuttonaction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    
    @IBOutlet weak var viewitlabel: UILabel!
    
    var nftImageUrl: String?
       var nftTitleText: String?
       var nftAuthorText: String?
       var nftPriceText: String?
    var nftID: String?          // ID of selected NFT
    var walletBalance: Double?  // user's balance
    var nftPrice: Double?       // actual price extracted
    var nftAvailable: Bool?     // isAvailable flag
    var alreadyOwned: Bool?     // if user already owns it

    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view2.isHidden = true         // hide success popup
           view1.isHidden = false
           viewneft1.isHidden = false
           buyneftbutton1.isHidden = false

           // Set passed values
           namelabel.text = nftTitleText
           typelabel.text = nftAuthorText
           pricelabel.text = nftPriceText

           if let url = nftImageUrl {
               cardimageview.loadImage(from: url)
           }
    }
    
    func showView1() {
        view1.isHidden = false
        viewneft1.isHidden = false
        buyneftbutton1.isHidden = false
    }
    func showAlert(_ message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    
    @IBAction func creaftneftbuttonaction(_ sender: Any) {
        guard let id = nftID, !id.isEmpty else {
                showAlert("NFT ID missing — cannot complete purchase.")
                return
            }

           
            let price = Double(nftPriceText ?? "0") ?? 0
            nftPrice = price

            //  Wallet balance MUST exist
            guard let balance = walletBalance else {
                showAlert("Unable to read wallet balance.")
                return
            }

            //  NFT must be available
            if nftAvailable == false {
                showAlert("This NFT is not available for purchase.")
                return
            }

            //  NFT should not already be purchased
            if alreadyOwned == true {
                showAlert("You already own this NFT.")
                return
            }

            // Wallet balance must be enough
            if balance < price {
                showAlert("Insufficient wallet balance to buy this NFT.")
                return
            }

            //  If ALL conditions pass → Show success popup
            view1.isHidden = true
            viewneft1.isHidden = true
            buyneftbutton1.isHidden = true

            view2.isHidden = false
            view2.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            view2.alpha = 0

            UIView.animate(
                withDuration: 0.25,
                delay: 0,
                usingSpringWithDamping: 0.7,
                initialSpringVelocity: 0.5,
                options: .curveEaseInOut,
                animations: {
                    self.view2.transform = .identity
                    self.view2.alpha = 1
                }
            )
    }
    
    
    @IBAction func closebuttontapped(_ sender: Any) {
        self.dismiss(animated: true)
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
