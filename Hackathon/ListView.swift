//
//  ListView.swift
//  Hackathon
//
//  Created by Malek Aloulou on 12/1/25.
//

import SwiftUI
import FirebaseAuth
struct ListView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack {
            Text("Updates coming...")
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Sign Out") {
                            do {
                                try Auth.auth().signOut()
                                print("🪵➡️ Log out successful!")
                                dismiss()
                            } catch {
                                print("😡 ERROR: Could not sign out!")
                            }
                        }
                    }
                }
        }
    }
}

#Preview {
    ListView()
}
