//
//  EditEventView.swift
//  FaceFacts
//
//  Created by Vitor Quadros on 23/07/25.
//

import SwiftUI
import SwiftData

struct EditEventView: View {
    @Bindable var event: Event
    
    @Query(sort: [
        SortDescriptor(\Event.name),
        SortDescriptor(\Event.location)
    ]) var events: [Event]
    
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
//    EditEventView()
//}
