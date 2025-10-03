//
//  ViewController.swift
//  DB_pizza
//
//  Created by ron on 3/10/2025.
//

import UIKit

class ViewController: UIViewController {

    let db = DatabaseManager()
    
    @IBOutlet weak var input_name: UITextField!
    @IBOutlet weak var input_price: UITextField!
    @IBOutlet weak var input_size: UISegmentedControl!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func save(_ sender: Any) {
        let name = input_name.text!
        var size = ""
        if input_size.selectedSegmentIndex == 0 {
            size = "small"
        } else {
            size = "large"
        }
        
        let price = Double(input_price.text!)!
        
        db.addRow(name: name, size: size, price: price)
    }
    
    @IBAction func view(_ sender: Any) {
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination as? SecondScreen {
            vc.pizzas = db.retrieveAllRows()
        }
    }
}

