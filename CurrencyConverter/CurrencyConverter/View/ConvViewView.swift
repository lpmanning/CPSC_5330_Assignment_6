//
//  ConvViewView.swift
//  CurrencyConverter
//
//  Created by Lia Manning on 2/15/26.
//

import UIKit

class ConvViewView: UIViewController {
    
    @IBOutlet weak var AmtInUSD: UILabel!
    
    @IBOutlet weak var euroOutput: UILabel?
    
    @IBOutlet weak var kronaOutput: UILabel?
    
    @IBOutlet weak var rupeeOutput: UILabel?
    
    @IBOutlet weak var belizeOutput: UILabel?
    
    
    @IBOutlet weak var euroLabel: UILabel?
    
    @IBOutlet weak var kronaLabel: UILabel?
    
    @IBOutlet weak var rupeeLabel: UILabel?
    
    @IBOutlet weak var belizeLabel: UILabel?
    
    var convLogic: ConvLogic?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
        // Do any additional setup after loading the view.
    }
    
    func updateUI() {
        guard let logic = convLogic else { return }
            
        AmtInUSD.text = "$\(logic.usd)"
            
        euroLabel?.isHidden = !logic.euroSwitch
        euroOutput?.isHidden = !logic.euroSwitch
        euroOutput?.text = "$\(logic.euroVal)"
            
        kronaLabel?.isHidden = !logic.kronaSwitch
        kronaOutput?.isHidden = !logic.kronaSwitch
        kronaOutput?.text = "$\(logic.kronaVal)"
            
        rupeeLabel?.isHidden = !logic.rupeeSwitch
        rupeeOutput?.isHidden = !logic.rupeeSwitch
        rupeeOutput?.text = "$\(logic.rupeeVal)"
            
        belizeLabel?.isHidden = !logic.belizeSwitch
        belizeOutput?.isHidden = !logic.belizeSwitch
        belizeOutput?.text = "$\(logic.belizeVal)"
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
