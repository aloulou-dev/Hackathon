//
//  PlaceResult.swift
//  Hackathon
//
//  Created by Malek Aloulou on 12/1/25.
//

import Foundation
import CoreLocation

struct PlaceResult : Identifiable, Hashable {
    let id: String
    
    let name: String
    
    let address: String
    
    let latitude: Double
    
    let longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    /// Convenience property to get a CLLocation
    var location: CLLocation {
        CLLocation(latitude: latitude, longitude: longitude)
    }

}
