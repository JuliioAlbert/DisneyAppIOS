//
//  ContentView.swift
//  DisneyApp
//
//  Created by Julio Gonzalez on 02/01/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var personajesVM = PersonajesVM()
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Lista de personajes de Disney")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding()
                
                if personajesVM.cargando {
                    ProgressView("Cargando personajes...")
                        .padding()
                } else if let error = personajesVM.mensajeError {
                    VStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.largeTitle)
                            .foregroundColor(.orange)
                        Text(error)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                } else {
                    List(personajesVM.personajes) { personaje in
                        NavigationLink {
                            InfoPersonaje(personaje: personaje)
                        } label: {
                            HStack {
                                AsyncImage(url: URL(string: personaje.imagen ?? "")) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Image(systemName: "person.circle.fill")
                                        .resizable()
                                        .foregroundColor(.gray)
                                }
                                .frame(width: 50, height: 50)
                                .clipShape(Circle())
                                
                                Text(personaje.nombre)
                                    .padding(.leading, 8)
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            personajesVM.descargarPersonajes()
        }
    }
}

#Preview {
    ContentView()
}
