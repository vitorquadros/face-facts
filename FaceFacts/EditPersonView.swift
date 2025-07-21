//
//  EditPersonView.swift
//  FaceFacts
//
//  Created by Vitor Quadros on 21/07/25.
//

import SwiftUI

struct EditPersonView: View {
    
    @Bindable var person: Person
    
    var body: some View {
        Form {
            Section {
                TextField("Name", text: $person.name)
                    .textContentType(.name)
                
                TextField("Email Address", text: $person.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }
            
            Section("Notes") {
                TextField("Details about this person", text: $person.details, axis: .vertical)
            }
        }
        .navigationTitle("Edit person")
        .navigationBarTitleDisplayMode(.inline)
    }
}

//#Preview {
//    EditPersonView(person: Person(name: "Name", emailAddress: "email@test.dev", details: "details"))
//}
