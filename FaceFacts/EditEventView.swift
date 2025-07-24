//
//  EditEventView.swift
//  FaceFacts
//
//  Created by Vitor Quadros on 23/07/25.
//

import SwiftUI

struct EditEventView: View {
@Bindable var event: Event
    
    
    
    var body: some View {
        Form {
            TextField("Name of event", text: $event.name)
            TextField("Location", text: $event.location)
        }
        .navigationTitle("Edit event")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    
}

//#Preview {
//    do {
//        let previewer = try Previewer()
//        EditEventView(event: previewer.event)
//            .modelContainer(previewer.container)
//    } catch {
//        Text("Error: \(error.localizedDescription)")
//    }
//}
