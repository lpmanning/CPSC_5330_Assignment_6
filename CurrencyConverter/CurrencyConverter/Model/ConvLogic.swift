//
//  ConvLogic.swift
//  CurrencyConverter
//
//  Created by Lia Manning on 2/15/26.
//

import Foundation

struct ConvLogic {
    
    var usd = 0
    var euroVal = 0
    var kronaVal = 0
    var rupeeVal = 0
    var belizeVal = 0
    var euroSwitch = true
    var kronaSwitch = true
    var rupeeSwitch = true
    var belizeSwitch = true
    
    mutating func setEuro(_ euroSwitchValue: Bool) {
        euroSwitch = euroSwitchValue
    }
    
    mutating func setKrona(_ kronaSwitchValue: Bool) {
        kronaSwitch = kronaSwitchValue
    }
    
    mutating func setRupee(_ rupeeSwitchValue: Bool) {
        rupeeSwitch = rupeeSwitchValue
    }
    
    mutating func setBelize(_ belizeSwitchValue: Bool) {
        belizeSwitch = belizeSwitchValue
    }
    
    mutating func calculate(_ usdAmount: Int) {
        usd = usdAmount
        
        let euroConv = 0.84 * 100
        let kronaConv = 122.12 * 100
        let rupeeConv = 90.56 * 100
        let belizeConv = 2.01 * 100
        
        euroVal = euroSwitch ? (usdAmount * Int(euroConv)) / 100 : 0
        kronaVal = kronaSwitch ? (usdAmount * Int(kronaConv)) / 100 : 0
        rupeeVal = rupeeSwitch ? (usdAmount * Int(rupeeConv)) / 100 : 0
        belizeVal = belizeSwitch ? (usdAmount * Int(belizeConv)) / 100 : 0
    }
}
