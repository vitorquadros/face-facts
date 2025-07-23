//
//  Event.swift
//  FaceFacts
//
//  Created by Vitor Quadros on 23/07/25.
//

import Foundation
import SwiftData

@Model
class Event {
    var name: String
    var location: String
    var people = [Person]()
    
    init(name: String, location: String) {
        self.name = name
        self.location = location
        self.people = []
    }
}
