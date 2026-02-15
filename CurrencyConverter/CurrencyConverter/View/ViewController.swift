//
//  ViewController.swift
//  CurrencyConverter
//
//  Created by Lia Manning on 2/15/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var usdText: UITextField!
    
    var convLogic = ConvLogic()
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func usdAmt(_ sender: UITextField) {
    }
    
    @IBAction func euro(_ sender: UISwitch) {
        convLogic.setEuro(sender.isOn)
    }
    
    @IBAction func krona(_ sender: UISwitch) {
        convLogic.setKrona(sender.isOn)
    }
    
    @IBAction func rupee(_ sender: UISwitch) {
        convLogic.setRupee(sender.isOn)
    }
    
    @IBAction func belize(_ sender: UISwitch) {
        convLogic.setBelize(sender.isOn)
    }
    
    @IBAction func calculate(_ sender: Any) {
        guard let text = usdText.text, let usdAmount = Int(text) else {
            print("Invalid input")
            return
        }
        
        convLogic.calculate(usdAmount)
        performSegue(withIdentifier: "toConversions", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toConversions" {
            let destinationVC = segue.destination as! ConvViewView
            destinationVC.convLogic = convLogic
        }
    }
}
