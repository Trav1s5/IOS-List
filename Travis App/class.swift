//
//  class.swift
//  Travis App
//
//  Created by etud2 on 05/06/2026.
//

import Foundation
import SwiftUI

class Festival :ObservableObject{
    @Published var numberOfTables: Int
    @Published var price: String //Double
    @Published var name: String
    
    //var salmon = Color(red :1.0 , green: 126.0/255.0, blue : 121.0/255.0)
    
    //var numberOfTables: Int
    //var price: Double
    //var name: String
    
    var maxRevenue: Double {
        (Double(price) ?? 0) * Double(numberOfTables)
    }
    
    var m2price : Double {
        // 1 table = 6 m2
        Double(maxRevenue) / Double(numberOfTables * 6)
    }
    
    init(name: String, numberOfTables: Int, price: String) {
        //self.salmon = salmon
        self.numberOfTables = numberOfTables
        self.price = price
        self.name = name
    }
    
}
