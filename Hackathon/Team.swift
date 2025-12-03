//
//  Team.swift
//  Hackathon
//
//  Created by Malek Aloulou on 12/1/25.
//

import Foundation
import FirebaseFirestore

struct Team: Codable, Identifiable {
    @DocumentID var id: String?
    var name = ""
    var university = ""
    var address = ""
    var latitude = 0.0
    var longitude = 0.0
}
