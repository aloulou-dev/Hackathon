//
//  TeamViewModel.swift
//  Hackathon
//
//  Created by Malek Aloulou on 12/1/25.
//

import Foundation
import FirebaseFirestore

@Observable
class TeamViewModel {
    
    static func saveTeam(team: Team) async -> String? {
        let db = Firestore.firestore()
        
        if let id = team.id { // if true, the place exists
            do {
                try db.collection("teams").document(id).setData(from: team)
                print("😎 Data updated successfully!")
                return id
            } catch {
                print("😡 ERROR: Could not update data in 'teams'. \(error.localizedDescription)")
                return id
            }
        } else { // This must be a new place, with no id, so we'll add / create the document
            do {
                let docref = try db.collection("teams").addDocument(from: team)
                print("🐣 Data added successfully!")
                return docref.documentID
            } catch {
                print("😡 ERROR: Could not create a new team in 'teams'. \(error.localizedDescription)")
                return nil
            }
        }
    }
}
