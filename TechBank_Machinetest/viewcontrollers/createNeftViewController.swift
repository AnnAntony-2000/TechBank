//
//  createNeftViewController.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 07/12/25.
//

import UIKit
import PhotosUI


class createNeftViewController: UIViewController {
    
    
    @IBOutlet weak var uploadimageview: UIImageView!
    
    @IBOutlet weak var uploadbutton: UIButton!
    
    @IBOutlet weak var titletextfield: UITextField!
    
    
    @IBOutlet weak var descriptiontextfield: UITextView!
    
    
    @IBOutlet weak var sellingpricetextfield: UITextField!
    
    
    
    @IBAction func createneftbuttonaction(_ sender: Any) {
        if titletextfield.text?.isEmpty ?? true {
                    showAlert("Please enter Title!")
                    return
                }

                if sellingpricetextfield.text?.isEmpty ?? true {
                    showAlert("Please enter Selling Price!")
                    return
                }

                if uploadimageview.image == nil {
                    showAlert("Please upload an NFT image before continuing.")
                    return
                }

                uploadNewNFT()
    }
    
    
    @IBAction func uploadbuttonaction(_ sender: Any) {
        openGallery()
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = false

                // Description TextView style
                descriptiontextfield.layer.cornerRadius = 12
                descriptiontextfield.layer.borderWidth = 1
                descriptiontextfield.layer.borderColor = UIColor.lightGray.cgColor
                descriptiontextfield.addDoneButtonOnKeyboard()

                // Title TextField
                titletextfield.layer.cornerRadius = 12
                titletextfield.layer.borderWidth = 1
                titletextfield.layer.borderColor = UIColor.lightGray.cgColor
                titletextfield.addDoneButtonOnKeyboard()

                // Price TextField
                sellingpricetextfield.layer.cornerRadius = 12
                sellingpricetextfield.layer.borderWidth = 1
                sellingpricetextfield.layer.borderColor = UIColor.lightGray.cgColor
                sellingpricetextfield.addDoneButtonOnKeyboard()
        // Do any additional setup after loading the view.
    }
    
    func openGallery() {
           var config = PHPickerConfiguration()
           config.filter = .images
           config.selectionLimit = 1

           let picker = PHPickerViewController(configuration: config)
           picker.delegate = self
           present(picker, animated: true)
       }

        // MARK: - Success Popup
        
    
    func uploadNewNFT() {

            let urlString = "https://nodeapi.techbank.live/interview/v2/beetobeeNftUpload"

            guard let url = URL(string: urlString) else {
                print("Invalid URL")
                return
            }

            print("---- NFT UPLOAD API CALLED ----")
            print("URL:", urlString)

            guard let image = uploadimageview.image,
                  let imageData = image.jpegData(compressionQuality: 0.7) else {
                print(" No image found")
                return
            }

            let boundary = "Boundary-\(UUID().uuidString)"

            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
            request.setValue("user-key", forHTTPHeaderField: "x-api-key")

            var body = Data()

            // Title
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"title\"\r\n\r\n")
            body.append("\(titletextfield.text ?? "")\r\n")

            // Description
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"description\"\r\n\r\n")
            body.append("\(descriptiontextfield.text ?? "")\r\n")

            // Price
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"sellingPrice\"\r\n\r\n")
            body.append("\(sellingpricetextfield.text ?? "")\r\n")

            // Image File
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"image\"; filename=\"nft.jpg\"\r\n")
            body.append("Content-Type: image/jpeg\r\n\r\n")
            body.append(imageData)
            body.append("\r\n")

            body.append("--\(boundary)--\r\n")
            request.httpBody = body


            // CALL API
            URLSession.shared.dataTask(with: request) { data, response, error in

                if let err = error {
                    print("❌ NETWORK ERROR:", err.localizedDescription)
                    DispatchQueue.main.async { self.showAlert(err.localizedDescription) }
                    return
                }

                guard let jsonData = data else {
                    print("❌ No response data")
                    return
                }

                if let httpResponse = response as? HTTPURLResponse {
                    print("STATUS CODE:", httpResponse.statusCode)
                }

                print("RAW RESPONSE:")
                print(String(data: jsonData, encoding: .utf8) ?? "nil")

                // SHOW SUCCESS POPUP
                DispatchQueue.main.async {
                    self.openSuccessPopup()
                }

            }.resume()
        }
    func openSuccessPopup() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(
            withIdentifier: "neftsuccessViewController"
        ) as? neftsuccessViewController {

            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .crossDissolve
            present(vc, animated: true)
        }
    }


        // MARK: - ALERT
        func showAlert(_ message: String) {
            let alert = UIAlertController(title: "Alert!", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }
extension createNeftViewController: PHPickerViewControllerDelegate {

    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)

        guard let provider = results.first?.itemProvider else { return }

        if provider.canLoadObject(ofClass: UIImage.self) {
            provider.loadObject(ofClass: UIImage.self) { [weak self] image, error in
                DispatchQueue.main.async {
                    self?.uploadimageview.image = image as? UIImage   //
                }
            }
        }
    }
}





// Data append helper
extension Data {
    mutating func append(_ string: String) {
        if let data = string.data(using: .utf8) {
            append(data)
        }
    }
   
}

