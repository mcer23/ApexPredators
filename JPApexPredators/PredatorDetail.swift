//
//  PredatorDetail.swift
//  JPApexPredators
//
//  Created by melissa estrada on 19/08/25.
//

import SwiftUI
import MapKit

struct PredatorDetail: View {
    let predator : ApexPredator
    
    @State var position: MapCameraPosition
    @Namespace var namespace //name group of transitions
    
    var body: some View {
        //with a List there is not need to add a ScrollView but without it is needed
        GeometryReader{ geo in
            ScrollView{
                ZStack (alignment: .bottomTrailing){
                    //bg
                    //predator esta enlazado a ApexPredator, aqui hay una variable llamada type que esta conectada a APType en donde cada case iguala al nombre de la imagen(land, air, sea)
                    Image(predator.type.rawValue)
                        .resizable()
                        .scaledToFit()
                        .overlay{
                            LinearGradient(stops: [
                                Gradient.Stop(color: .clear, location: 0.88),
                                Gradient.Stop(color: .black, location: 1)
                            ], startPoint: .top, endPoint: .bottom)
                        }
                       
                    
                    //dino img
                    Image(predator.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: geo.size.width/1.5, height: geo.size.height/3.7)
                        .scaleEffect(x:-1)
                        .shadow(color: .black, radius: 7)
                        .offset(y:20)
                }
                //its set to modify the aligment of this container (to the left)
                VStack(alignment:.leading){
                    //dino name
                    Text(predator.name)
                        .font(.largeTitle)
                    
                    //current location
                    NavigationLink{
                        PredatorMap(position: .camera(MapCamera(
                            centerCoordinate: predator.location,
                            distance: 1000,
                            //which direction is facing and what angle we're looking at things
                            heading: 250,
                            pitch: 80)))
                        //.zoom(sourceID, Name ID) SourceID and name ID are how we identify multiple views that we want to connect
                        .navigationTransition(.zoom(sourceID: 1, in: namespace))
                    }label: {
                        Map(position: $position){
                            Annotation(predator.name, coordinate: predator.location) {
                                Image(systemName: "mappin.and.ellipse")
                                    .font(.largeTitle)
                                    .imageScale(.large)
                                    .symbolEffect(.pulse)
                            }
                            .annotationTitles(.hidden)
                        }
                        .frame(height:125)
                        
                        .overlay(alignment: .trailing){
                            Image(systemName:"greaterthan")
                                .imageScale(.large)
                                .font(.title3)
                                .padding(.trailing, 10)
                        }
                        .overlay(alignment:.topLeading){
                            Text("Current Location")
                                .padding([.leading, .bottom], 10)
                                .padding(.trailing, 8)
                                .background(.black.opacity(0.22) )
                                .clipShape(.rect(bottomTrailingRadius:15))
                            
                        }
                        .clipShape(.rect(cornerRadius: 15))
                            
                    }
                    .matchedTransitionSource(id: 1, in: namespace)
                    
                    //appears in
                    Text ("Apears in")
                        .font(.title3)
                        .padding(.top)
                    // For every single item in the predator.movies array, I want you to identify it by its id and assign it to the variable movie. then print it
                    
                    ForEach(predator.movies, id: \.self){ movie in
                    Text("•" + movie)
                            .font(.subheadline)
                    }
                    
                    //movies moment
                    Text("Movie moments")
                        .font(.title)
                        .padding(.top, 15)
                    ForEach(predator.movieScenes){ scene in
                        Text(scene.movie)
                            .font(.title2)
                            .fontWeight(.medium)
                            .padding(.vertical,1)
                        Text(scene.sceneDescription)
                            .padding(.bottom,15)
                    }
                    
                    //link more info
                    Text ("Read more:")
                        .font(.caption)
                    Link(predator.link, destination: URL(string: predator.link)!)
                }
                .padding()
                //forces the VStack to take up the full available width of the screen.
                .frame(width: geo.size.width, alignment: .leading)
                
                
            }
            
        }
        .ignoresSafeArea()
        //this is to eliminate the toolbar bug from swiftUI when using NavigationLink
        .toolbarBackground(.automatic)
        
    }
}

#Preview {
    let predator = Predators().apexPredators[2]
    //This NavigationStack is to make the current location a container view
    NavigationStack{
        //this line is to provide "mock" or sample data to your view for the preview.
        PredatorDetail(predator: predator, position: .camera(
            MapCamera(
                centerCoordinate: predator.location,
                distance: 30000
            )))
        .preferredColorScheme(.dark)
    }
}
