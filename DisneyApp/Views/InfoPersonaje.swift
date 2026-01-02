//
//  InfoPersonaje.swift
//  DisneyApp
//
//  Created by Julio Gonzalez on 02/01/26.
//
 
import SwiftUI

struct InfoPersonaje: View {
    
    let personaje: Personaje
    
    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 20) {
                
                Text(personaje.nombre)
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.top)
                
                let dir = personaje.imagen ?? "https://www.creativefabrica.com/wp-content/uploads/2020/12/29/Line-File-Not-Found-Icon-Office-Graphics-7428373-1.jpg"
                
                AsyncImage(url: URL(string: dir)) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(15)
                            .shadow(radius: 10)
                    } else if phase.error != nil {
                        VStack {
                            Image(systemName: "exclamationmark.octagon.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.red)
                            Text("Error al cargar imagen")
                                .foregroundColor(.red)
                        }
                        .frame(height: 200)
                    } else {
                        ProgressView()
                            .frame(height: 200)
                    }
                }
                .frame(width: 320)
                
                VStack(alignment: .leading, spacing: 15) {
                    
                    if let peliculas = personaje.peliculas, !peliculas.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Películas:")
                                .font(.headline)
                                .foregroundColor(.blue)
                            
                            ForEach(peliculas.prefix(5), id: \.self) { pelicula in
                                Text("• \(pelicula)")
                                    .font(.subheadline)
                            }
                        }
                    }
                    
                    if let programas = personaje.programasTv, !programas.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Programas de TV:")
                                .font(.headline)
                                .foregroundColor(.purple)
                            
                            ForEach(programas.prefix(5), id: \.self) { programa in
                                Text("• \(programa)")
                                    .font(.subheadline)
                            }
                        }
                    }
                    
                    if let juegos = personaje.videoJuegos, !juegos.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Videojuegos:")
                                .font(.headline)
                                .foregroundColor(.green)
                            
                            ForEach(juegos.prefix(5), id: \.self) { juego in
                                Text("• \(juego)")
                                    .font(.subheadline)
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        InfoPersonaje(personaje: Personaje(
            id: 1,
            nombre: "Mickey Mouse",
            imagen: "https://static.wikia.nocookie.net/disney/images/9/99/Mickey_Mouse_Disney_1.png",
            peliculas: ["Fantasía"],
            programasTv: ["Mickey Mouse Clubhouse"],
            videoJuegos: ["Kingdom Hearts"]
        ))
    }
}
