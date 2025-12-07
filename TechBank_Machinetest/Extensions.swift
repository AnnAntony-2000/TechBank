//
//  Extensions.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 05/12/25.
//

import Foundation
import UIKit

extension UIImageView {

    func loadImage(from urlString: String) {

        self.image = nil   // <-- THIS WORKS because `self` is UIImageView

        print("Loading image:", urlString)

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in

            if let http = response as? HTTPURLResponse {
                print("Status Code:", http.statusCode)
            }

            guard let data = data,
                  let image = UIImage(data: data) else {
                print("Failed to decode:", urlString)
                return
            }

            DispatchQueue.main.async {
                self.image = image     // <-- THIS IS VALID
            }

        }.resume()
    }
}
extension UITextField {
    func addDoneButtonOnKeyboard() {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()

        let done = UIBarButtonItem(title: "Done",
                                   style: .plain,
                                   target: self,
                                   action: #selector(doneButtonTapped))
        toolbar.items = [done]
        self.inputAccessoryView = toolbar
    }

    @objc private func doneButtonTapped() {
        self.resignFirstResponder()
    }
}

extension UITextView {
    func addDoneButtonOnKeyboard() {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()

        let done = UIBarButtonItem(title: "Done",
                                   style: .plain,
                                   target: self,
                                   action: #selector(doneButtonTapped))

        toolbar.items = [done]
        self.inputAccessoryView = toolbar
    }

    @objc private func doneButtonTapped() {
        self.resignFirstResponder()
    }
}
