//
//  ApexPredator.swift
//  JPApexPredators
//
//  Created by melissa estrada on 14/08/25.

// Model Data
import SwiftUI
import MapKit
struct ApexPredator: Decodable, Identifiable {
    //struct have properties
    let id: Int
    let name: String
    let type: APType
    let latitude: Double
    let longitude: Double
    let movies: [String]
    let movieScenes: [MovieScene]
    let link: String
    
    var image: String
        {
            name.lowercased().replacingOccurrences(of: " ", with: "")
        }
    
    var location: CLLocationCoordinate2D{
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    
    struct MovieScene: Decodable, Identifiable {
        let id: Int
        let movie: String
        let sceneDescription: String
        
    }
    
    
}
// se mueve para que pueda usar en Predators func filter(by type: APType) y en cualquier lado
enum APType: String, Decodable, CaseIterable, Identifiable{
    case all
    case land
    case air
    case sea
    
    //Identifiable needs an id
    var id: APType{
        self //a computer property always equal to self
    }
    
    var background: Color{
        switch self {
        case .land:
            .brown
        case .air:
            .teal
        case .sea:
            .blue
        case .all:
            .white
        }
    }
    var icon: String{
        switch self {
        case .all:
            "shippingbox"
        case .land:
            "leaf"
        case .air:
            "wind"
        case .sea:
            "drop"
        }
    }
}

