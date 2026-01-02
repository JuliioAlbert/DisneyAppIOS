//
//  DatosPersonaje.swift
//  DisneyApp
//
//  Created by Julio Gonzalez on 02/01/26.
//

 
import Foundation

// MARK: - Estructura principal que recibe la respuesta del API
struct DatosPersonajes: Codable {
    var info: Info
    var data: [Personaje]
}

// MARK: - Información general de la respuesta
struct Info: Codable {
    var count: Int
    var totalPages: Int
    var previousPage: String?
    var nextPage: String?
}

// MARK: - Estructura de cada personaje
struct Personaje: Codable, Identifiable {
    var id: Int
    var nombre: String
    var imagen: String?
    var peliculas: [String]?
    var programasTv: [String]?
    var videoJuegos: [String]?
    
    // CodingKeys para mapear los nombres JSON a Swift
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case nombre = "name"
        case imagen = "imageUrl"
        case peliculas = "films"
        case programasTv = "tvShows"
        case videoJuegos = "videoGames"
    }
}
