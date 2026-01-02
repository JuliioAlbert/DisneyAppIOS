//
//  Modelo.swift
//  DisneyApp
//
//  Created by Julio Gonzalez on 02/01/26.
//

 

import Foundation

class Modelo {
    
    private let DIRECCION_PERSONAJES = "https://api.disneyapi.dev/character?page=6"
    
    // MARK: - Descarga la lista de personajes de forma asíncrona
    func descargarPersonajes() async throws -> DatosPersonajes {
        
        // 1. Convierte la dirección del servicio a URL
        guard let url = URL(string: DIRECCION_PERSONAJES) else {
            throw URLError(.badURL)
        }
        
        // 2. Crea un URLRequest con política adecuada para el caché
        var request = URLRequest(url: url)
        request.cachePolicy = .returnCacheDataElseLoad
        
        // 3. Declara que el método HTTP que vas a usar es GET
        request.httpMethod = "GET"
        
        // 4. Usa la función asíncrona data de la sesión compartida para descargar los datos
        let (data, response) = try await URLSession.shared.data(for: request)
        
        // 5. Verifica que la respuesta es válida y tiene el código 200
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        // 6. Convierte los datos JSON a DatosPersonajes
        let decoder = JSONDecoder()
        let datosPersonajes = try decoder.decode(DatosPersonajes.self, from: data)
        
        // 7. Finalmente regresa los datos convertidos
        return datosPersonajes
    }
}
