//
//  LandingPageViewController.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 05/12/25.
//

import UIKit

class LandingPageViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate,UICollectionViewDelegateFlowLayout, UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return myCoinsList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
                    withIdentifier: "coinTableViewCell",
                    for: indexPath
                ) as! coinTableViewCell
                
                let coin = myCoinsList[indexPath.row]
                
                cell.tableviewname.text = coin.symbol
                cell.tableviewval.text = "\(coin.balance ?? 0.0) \(coin.symbol ?? "")"
                
                switch coin.symbol?.lowercased() {
                case "bnb":
                    cell.tableviewimage.image = UIImage(named: "Bnb3XLogo")
                case "eth":
                    cell.tableviewimage.image = UIImage(named: "eth3xLogo")
                case "btc":
                    cell.tableviewimage.image = UIImage(named: "btc3xlogo")
                case "usdt":
                    cell.tableviewimage.image = UIImage(named: "usdt3xlogo")
                default:
                    cell.tableviewimage.image = UIImage(named: "defaultCoin")
                }
                
                return cell
    }
    
    func tableView(_ tableView: UITableView,
                       heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 100
        }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return isShowingNFTs ? myNFTList.count : productList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "LandingScreenCollectionViewCell",
            for: indexPath
        ) as! LandingScreenCollectionViewCell

        if isShowingNFTs {
            let nft = myNFTList[indexPath.row]

            cell.collectionname.text = nft.title ?? ""
            cell.collectionprice.text = String(format: "%.4f %@", nft.price ?? 0.0, nft.currency ?? "")
            cell.imagecollection.image = nil

            if let url = nft.imageUrl {
                cell.imagecollection.loadImage(from: url)
            }

        } else {
            let item = productList[indexPath.row]

            cell.collectionname.text = item.title ?? ""
            cell.collectionprice.text = "\(item.price ?? 0.0) \(item.currency ?? "")"
            cell.imagecollection.image = nil

            if let url = item.imageUrl {
                cell.imagecollection.loadImage(from: url)
            }
        }

        return cell
    }


    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

        let vc = storyboard?.instantiateViewController(
            withIdentifier: "BuyNFTPageViewController"
        ) as! BuyNFTPageViewController

        if isShowingNFTs {
            // USER NFT LIST
            let nft = myNFTList[indexPath.row]

            vc.nftImageUrl = nft.imageUrl
            vc.nftTitleText = nft.title
            vc.nftAuthorText = nft.createdBy ?? nft.owner ?? "Unknown"
            vc.nftDescriptionText = nft.description
            vc.nftPriceText = String(format: "%.4f %@", nft.price ?? 0.0, nft.currency ?? "")

            // REQUIRED FIELDS
            vc.nftID = nft.id
            vc.nftAvailable = nft.available
            vc.alreadyOwned = !(nft.available ?? true)
            vc.nftPriceValue = nft.price ?? 0.0

        } else {
            // MARKETPLACE PRODUCT
            let product = productList[indexPath.row]

            vc.nftImageUrl = product.imageUrl
            vc.nftTitleText = product.title
            vc.nftAuthorText = product.createdBy ?? product.owner ?? "Unknown"
            vc.nftDescriptionText = product.description
            vc.nftPriceText = String(format: "%.4f %@", product.price ?? 0.0, product.currency ?? "")

            // REQUIRED FIELDS
            vc.nftID = product.id
            vc.nftAvailable = product.available
            vc.alreadyOwned = !(product.available ?? true)
            vc.nftPriceValue = product.price ?? 0.0
        }

        // PASS WALLET BALANCE
        vc.walletBalance = myCoinsList.first?.balance ?? 0.0

        navigationController?.pushViewController(vc, animated: true)
    }

    
    
    
    
    var productList: [ProductListResponse] = []
    var myCoinsList: [CoinListDataModel] = []
    var myNFTList: [MyNFTListDataModel] = []

    var isShowingNFTs = false
    
    
    @IBOutlet weak var firstcollectionview: UICollectionView!
    
    
    
    @IBOutlet weak var segmentfirst: UISegmentedControl!
    
    
    @IBOutlet weak var segmentsecond: UISegmentedControl!
    
    
    
    
    @IBAction func segment1(_ sender: Any) {
        let index = segmentfirst.selectedSegmentIndex

            if index == 0 {
                // MARKETPLACE selected
                firstView.isHidden = false
                secondview.isHidden = true
                tableview.isHidden = true

                segmentsecond.isHidden = true
                createneftbutton.isHidden = true

                fetchProducts() // reload products
            } else {
                // MY WALLETS selected
                firstView.isHidden = false
                secondview.isHidden = true
                tableview.isHidden = true

                segmentsecond.isHidden = false
                createneftbutton.isHidden = false

                // IMPORTANT: Load My NFTs first
                getMyNfts()
            }
    }
    
    
    
    
    
    
    
    
    
    @IBAction func segment2(_ sender: Any) {
        
        let index = segmentsecond.selectedSegmentIndex

            if index == 0 {
                // NFTs selected
                secondview.isHidden = true
                tableview.isHidden = true

              
                getMyNfts()
            } else {
                // Coins selected
                secondview.isHidden = false
                tableview.isHidden = false

                getMyCoins()
            }
        
    }
    
    @IBAction func createneftbuttonaction(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(
                withIdentifier: "CreateneftViewController"
            ) as! createNeftViewController
            
            navigationController?.pushViewController(vc, animated: true)
    }
    
    
    
    
    @IBOutlet weak var createneftbutton: UIButton!
    
    
    @IBOutlet weak var firstView: UIView!
    @IBOutlet weak var tableview: UITableView!
    
    @IBOutlet weak var secondview: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        firstView.isHidden = false
           secondview.isHidden = true
           tableview.isHidden = true
           tableview.isScrollEnabled = false

           // Hide these on first load
           segmentsecond.isHidden = true
           createneftbutton.isHidden = true

           setupCollectionViewLayout()
           firstcollectionview.delegate = self
           firstcollectionview.dataSource = self
        
        tableview.delegate = self
        tableview.dataSource = self
           fetchProducts()
    }
    
    func fetchProducts() {

        let urlString = "https://nodeapi.techbank.live/interview/v2/beetobeeGetProducts"

        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("user-key", forHTTPHeaderField: "x-api-key")

        URLSession.shared.dataTask(with: request) { data, response, error in
            
            print("---- API CALLED ----")
            print("URL:", urlString)

            if let err = error {
                print("NETWORK ERROR:", err.localizedDescription)
                return
            }

            guard let jsonData = data else {
                print("No data received")
                return
            }

            // Print raw server response
            if let httpResponse = response as? HTTPURLResponse {
                print("STATUS CODE:", httpResponse.statusCode)
            }

            print("RAW RESPONSE:")
            print(String(data: jsonData, encoding: .utf8) ?? "nil")

            // Decode JSON
            do {
                let decoded = try JSONDecoder().decode(ProductListResponseWrapper.self, from: jsonData)
                self.productList = decoded.items

                DispatchQueue.main.async {
                    self.firstcollectionview.reloadData()
                }

            } catch {
                print("JSON DECODE ERROR:", error.localizedDescription)
            }

        }.resume()
    }
    
    func getMyCoins() {

        let urlString = "https://nodeapi.techbank.live/interview/v2/beetobeeMywalletBalance?userid=user-001&email=jane.cooper@example.com"

        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("user-key", forHTTPHeaderField: "x-api-key")

        URLSession.shared.dataTask(with: request) { data, response, error in
            
            print("---- COIN API CALLED ----")
            print("URL:", urlString)

            if let err = error {
                print("NETWORK ERROR:", err.localizedDescription)
                return
            }

            guard let jsonData = data else {
                print("No data received")
                return
            }

            if let httpResponse = response as? HTTPURLResponse {
                print("STATUS CODE:", httpResponse.statusCode)
            }

            print("RAW RESPONSE:")
            print(String(data: jsonData, encoding: .utf8) ?? "nil")

            if let decoded = CoinListResponseWrapper.decode(from: jsonData) {
                self.myCoinsList = decoded.coins   // <-- FIXED
            }

            DispatchQueue.main.async {
                self.tableview.reloadData()
            }

        }.resume()
    }
    
    func getMyNfts() {

        let urlString = "https://nodeapi.techbank.live/interview/v2/beetobeeMyNfts?userid=user-001&email=jane.cooper@example.com"

        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("user-key", forHTTPHeaderField: "x-api-key")

        URLSession.shared.dataTask(with: request) { data, response, error in
            
            print("---- MY NFT API CALLED ----")
            print("URL:", urlString)

            if let err = error {
                print("NETWORK ERROR:", err.localizedDescription)
                return
            }

            guard let jsonData = data else {
                print("No data received")
                return
            }

            if let httpResponse = response as? HTTPURLResponse {
                print("STATUS CODE:", httpResponse.statusCode)
            }

            print("RAW RESPONSE:")
            print(String(data: jsonData, encoding: .utf8) ?? "nil")

            // MARK: Decode JSON using your wrapper
            if let decoded = MyNFTListResponseWrapper.decode(from: jsonData) {
                self.myNFTList = decoded.items
            }

            DispatchQueue.main.async {
                self.firstcollectionview.reloadData()
            }

        }.resume()
    }



    
    func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        let spacing: CGFloat = 12

        let width = (firstcollectionview.bounds.width - (spacing * 3)) / 2
        layout.itemSize = CGSize(width: width, height: 220)

        layout.sectionInset = UIEdgeInsets(top: spacing, left: spacing, bottom: spacing, right: spacing)
        layout.minimumInteritemSpacing = spacing
        layout.minimumLineSpacing = spacing

        firstcollectionview.collectionViewLayout = layout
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
