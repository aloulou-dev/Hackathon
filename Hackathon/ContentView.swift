//
//  ContentView.swift
//  Hackathon
//
//  Created by Malek Aloulou on 12/1/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    
    @State private var selectedPlace: PlaceResult?
    
    private let mapDimension = 2750.0 // meters
    private var mapCameraPosition: MapCameraPosition {
        let coordinate = CLLocationCoordinate2D(
            latitude: selectedPlace?.latitude ?? 0.0,
            longitude: selectedPlace?.longitude ?? 0.0
        )
        return .region(
            MKCoordinateRegion(
                center: coordinate,
                latitudinalMeters: mapDimension,
                longitudinalMeters: mapDimension
            )
        )
    }
    
    var body: some View {
        VStack {
            // The search button
            PlaceSearchButton("Location") { place in
                selectedPlace = place
            }
            .buttonStyle(.borderedProminent)
            
            Text("Name: \(selectedPlace?.name ?? "n/a")")
            Text("Address: \(selectedPlace?.address ?? "n/a")")
            Text("Coordinates: \(selectedPlace?.latitude ?? 0.0), \(selectedPlace?.longitude ?? 0.0)")
            
            if let place = selectedPlace {
                Map(position: .constant(mapCameraPosition)) {
                    Marker(
                        place.name,
                        coordinate: CLLocationCoordinate2D(
                            latitude: place.latitude,
                            longitude: place.longitude
                        )
                    )
                    
                    UserAnnotation()
                }
                .mapControls {
                    MapUserLocationButton()
                    MapCompass()
                }
                .mapStyle(.standard(pointsOfInterest: .all))
            }

                 
            Spacer()
        }
        .padding()
        .font(.title2)
    }
}

#Preview {
    ContentView()
}
