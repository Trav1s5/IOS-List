//
//  ContentView.swift
//  Travis App
//
//  Created by etud2 on 03/06/2026.
//

import SwiftUI

struct ContentView: View {
    
    var salmon = Color(red: 1.0, green: 126.0/255.0, blue:
    121.0/255.0)
    @StateObject var festival = Festival (name: "Festival", numberOfTables: 10, price: "100")
    
    
//    @State var numberOfTables : Int = 10
//    @State var price : String = "100"
    // var maxRevenue : Int {
//        (Int(price) ?? 0) * numberOfTables
//    }
//    
//    var m2price : Double {
//        // 1 table = 6 m2
//        Double(maxRevenue) / Double(numberOfTables * 6)
//    }
    
//    @State var name: String = "Festival"
    
    
    var body: some View {
        
        VStack {
            
            Text(festival.name)
                .font(.title)
                .foregroundColor(.purple)
            
            HStack() {
                VStack(alignment: .leading){
                    Text("Name:")
                    Text("Number of table:")
                    Text("Table price:")
                    Text("m2 price:")
                    Text("Max revenue:")
                }
                .padding(.trailing, 50.0)
                VStack(alignment: .leading) {
                    TextField("Name", text: $festival.name)
                    Stepper {
                        Text(String(festival.numberOfTables))
                    } onIncrement: {
                        festival.numberOfTables += 1
                    } onDecrement: {
                        festival.numberOfTables -= 1
                    }
//                    TextField("Table price", text: $price )
//                        .keyboardType(.decimalPad)
//                        .onAppear(
//                            priceText = String (festival.price)
//                        )
//                            .onChange(of: priceText){
//                                festival.price = Double(newValue) 
//                            }
                    Text(String(festival.m2price.formatted(.number.precision(.fractionLength(2)))))
                    Text(String(festival.maxRevenue))
                }
                Spacer()
            }
            HStack() {
                VStack(alignment: .leading){
                    Text("Name:")
                    Text("Number of table:")
                    Text("Table price:")
                    Text("m2 price:")
                    Text("Max revenue:")
                }
                .padding(.trailing, 50.0)
                VStack(alignment: .leading) {
                    TextField("Name", text: $festival.name)
                    Stepper {
                        Text(String(festival.numberOfTables))
                    } onIncrement: {
                        festival.numberOfTables += 1
                    } onDecrement: {
                        festival.numberOfTables -= 1
                    }
                    TextField("Table price", text: $festival.price)
                    Text(String(festival.m2price.formatted(.number.precision(.fractionLength(2)))))
                    Text(String(festival.maxRevenue))
                }
                Spacer()
            }
            Spacer().frame(height:40)
            HStack {
                
                Button("Default price", action: {festival.price="100"} )
                  .padding(10)
                  .frame(width: 138)
                  .background(salmon.opacity(0.25))
                  .foregroundColor(salmon)
                  .cornerRadius(10)
                  .overlay(
                      RoundedRectangle(cornerRadius: 12)
                          .stroke(salmon, lineWidth: 2)
                  )
                  .padding()
                
                Button("Default number", action: {festival.numberOfTables = 80})
                  .padding(10)
                  .frame(width: 138)
                  .background(.teal.opacity(0.25))
                  .cornerRadius(10)
                  .overlay(
                      RoundedRectangle(cornerRadius: 12)
                          .stroke(Color.blue, lineWidth: 2)
                  )
            }
            Spacer()
        }
        .padding(20)
      
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
