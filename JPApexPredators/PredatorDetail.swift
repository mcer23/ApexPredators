//
//  PredatorDetail.swift
//  JPApexPredators
//
//  Created by melissa estrada on 19/08/25.
//

import SwiftUI

struct PredatorDetail: View {
    let predator : ApexPredator
    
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
                    
                    //dino img
                    Image(predator.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: geo.size.width/1.5, height: geo.size.height/3.7)
                        .scaleEffect(x:-1)
                        .shadow(color: .black, radius: 7)
                        .offset(y:20)
                }
                //dino name
                
                //current location
                
                //appears in
                
                //movies moment
                
                //link more info
                
                
            }
            
        }
        .ignoresSafeArea()
    }
}

#Preview {
    //this line is to provide "mock" or sample data to your view for the preview.
    PredatorDetail(predator: Predators().apexPredators[16])
//        .preferredColorScheme(.dark)
}
