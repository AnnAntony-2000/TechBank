//
//  neftsuccessViewController.swift
//  TechBank_Machinetest
//
//  Created by Ann Antony on 07/12/25.
//

import UIKit

class neftsuccessViewController: UIViewController {
    
    
    @IBOutlet weak var view1: UIView!
    
    
    @IBOutlet weak var tickimageview: UIImageView!
    
    @IBOutlet weak var neftsuccesslabel: UILabel!
    
    @IBOutlet weak var neftvisiblelabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func viewneftbuttonaction(_ sender: Any) {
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
