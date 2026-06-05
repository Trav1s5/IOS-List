//
//  ListView.swift
//  Travis App
//
//  Created by etud2 on 05/06/2026.
//

import SwiftUI

struct ListView: View {
    @State var items =
    [
        "Pop Music",
        "RnB Music",
        "Trap Music"
    ]

    var body: some View {
        
        VStack{
            VStack{
            List {
            ForEach(items, id: \.self){ item in
            Text(item)
            }
            .onDelete{ indexSet in
            items.remove(atOffsets: indexSet)
            }
            .onMove{ indexSet, index in
            items.move(fromOffsets: indexSet, toOffset: index)
            }
            }
            EditButton()
            }
        }
    }
}

struct ListView_Previezs: PreviewProvider{
    static var previews: some View {
        ListView()
    }
}
