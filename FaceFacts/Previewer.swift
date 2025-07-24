//
//  Previewer.swift
//  FaceFacts
//
//  Created by Vitor Quadros on 24/07/25.
//

import Foundation
import SwiftData

@MainActor
struct Previewer {
    let container: ModelContainer
    let event: Event
    let person: Person
    
    init() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        container = try ModelContainer(for: Person.self, configurations: config)
        
        event = Event(name: "Dimension Jump", location: "Nottingham")
        person = Person(name: "Dave", emailAddress: "dave@test.dev", details: "", metAt: event)
        
        container.mainContext.insert(person)
    }
}
