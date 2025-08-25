//
//  PredatorMap.swift
//  JPApexPredators
//
//  Created by melissa estrada on 24/08/25.
//

import SwiftUI
import MapKit

struct PredatorMap: View {
    //Creating a new instance
    let predators = Predators()
    //the MapCameraPosition connects with the #Preview {PredatorMap (position: ...)
    @State var position: MapCameraPosition
    @State var satelite = false
    
    var body: some View {
        //And here we are calling the MapCameraPosition that we set before.
        Map(position:$position){
            ForEach(predators.apexPredators){predator in
                Annotation(predator.name, coordinate: predator.location) { //press enter to move down this section
                    Image(predator.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 100)
                        .shadow(color:.black ,radius: 3)
                        .scaleEffect(x:-1)
                }
            }
        }
        // .mapStyle(.imagery(elevation:.realistic) modifies the map view, the T-rex looks floating bc of iphone maps, not out code.
        .mapStyle(satelite ? .imagery(elevation: .realistic) : .standard(elevation:.realistic))
        .overlay(alignment: .bottomTrailing){
            Button{
                satelite.toggle()
            } label: {
                Image(systemName: satelite ? "globe.americas" : "globe.americas.fill")
                    .font(.largeTitle)
                    .imageScale(.large)
                    .padding(6)
                    .background(.blue)
                    .clipShape(.rect(cornerRadius: 50))
                    .padding()
                
            }
        }
        .toolbarBackground(.automatic)
    }
}

#Preview {
    let predator = Predators().apexPredators[2]
    
    PredatorMap(position: .camera(MapCamera(
        centerCoordinate: predator.location,
        distance: 1000,
        //which direction is facing and what angle we're looking at things
        heading: 250,
        pitch: 80))
    )
    .preferredColorScheme(.dark)
}
