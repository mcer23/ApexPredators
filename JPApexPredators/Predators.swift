//
//  Predators.swift
//  JPApexPredators
//
//  Created by melissa estrada on 14/08/25.

// Conexión con JSON

import Foundation

class Predators{
    //Master list: serves as the source of truth.
    var allApexPredators: [ApexPredator] = []
    //Aqui se guarda lo decodado y es var porque cambia de empty a info
    //working list: serves as the list that is displayed to the user.
    var apexPredators: [ApexPredator] = []
    
    //Initializing a new predator class
    init(){
        decodeApexPredatorData()
    }
    
    func decodeApexPredatorData(){
        //Makes the code read our JSON
        if let url = Bundle.main.url(forResource: "jpapexpredators", withExtension: "json") {
            do{
                //Intenta obtener el Data del url
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
//                apexPredators = try decoder.decode([ApexPredator].self, from: data)
                allApexPredators = try decoder.decode([ApexPredator].self, from: data)
                apexPredators = allApexPredators
                
            } catch{
                print("Error decoding JSON data: \(error)")
            }
        }
        
    }
    func search (for searchTerm: String) -> [ApexPredator]{
        if searchTerm.isEmpty{
            return apexPredators
        } else{
            return apexPredators.filter {
                predator in
                predator.name.localizedCaseInsensitiveContains(searchTerm)
                //match whatever they are typing
            }
        }
    }
    func sort (by alphabetical: Bool){
        apexPredators.sort{predator1, predator2 in
            if alphabetical{// si es true busca en la lista de dinosaurios en orden alfabetico
                predator1.name < predator2.name
            } else{// si es falso busca en la lista de dinosaurios en orden de id
                predator1.id < predator2.id
            }
            
        }
    }
    func filter(by type: APType){
        //since we dont have a type "all" swift shows and empty list
        if type == .all{
            //Will have a bug if we keep this section empty
            apexPredators = allApexPredators
        } else{
            apexPredators = allApexPredators.filter {predator in
                predator.type == type
        }
        
        }
    }
}

