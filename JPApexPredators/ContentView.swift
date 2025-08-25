//
//  ContentView.swift
//  JPApexPredators
//
//  Created by melissa estrada on 14/08/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    let predators = Predators()
    
    @State var searchText = "" //Here is where the users input holds
    //For 2 btn designs
    @State var alphabelical = false
    @State var currentSelection = APType.all
    
    //computed property
    var filterDinos: [ApexPredator]{
        predators.filter(by: currentSelection)
        
        predators.sort(by: alphabelical)
        return predators.search(for: searchText)
        //Go to the predators object and call its search method, passing searchText as the argument.
        
    }
    var body: some View {
        //functionality view, has to wrap the list so it can work
        NavigationStack{
            List(filterDinos){ predator in
                NavigationLink{
                    //this is the same info set in the #Preview
                    PredatorDetail(predator: predator, position: .camera(
                        MapCamera(
                            centerCoordinate: predator.location,
                            distance: 30000
                        )))
                    //Distance es para indicar que tan alto quiero que se vea el mapa, se coloca en ft.
                } label:{ // it's a btn for the navigation stack
                    HStack{
                        //dino img
                        Image(predator.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .shadow(color: .white, radius: 1)
                        VStack(alignment: .leading){
                            Text(predator.name)
                                .fontWeight(.bold)
                            
                            
                            //type
                            Text(predator.type.rawValue.capitalized)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .padding(.horizontal,13)
                                .padding(.vertical,5)
                                .background(predator.type.background)
                                .clipShape(.capsule)
                        }
                    }
                }
            }
            .navigationTitle("Apex Predators")
            .searchable(text: $searchText)
            .autocorrectionDisabled()
            .animation(.default, value: searchText)
            .toolbar{
                //tool for sort
                ToolbarItem(placement: .topBarLeading){
                    Button{
                        withAnimation{
                            alphabelical.toggle()
                        }
                    }label:{
                        //ternary
                        Image(systemName: alphabelical
                              ? "movieclapper" : "textformat")
                        //animation
                        .symbolEffect(.bounce, value: alphabelical)
                    }
                }
                //tool for filter
                ToolbarItem(placement:.topBarTrailing){
                    Menu{
                        //the title appears for some apple products
                        Picker("Filter", selection: $currentSelection.animation()){
                            ForEach(APType.allCases){ type in
                                Label(type.rawValue.capitalized,systemImage: type.icon)
                            }
                        }
                    } label:{
                        Image(systemName:"line.3.horizontal.decrease")
                    }
                }
                
            }
        }
        .preferredColorScheme(.dark)
        
    }
}

#Preview {
    ContentView()
}
