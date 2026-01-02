//
//  PersonajesVM.swift
//  DisneyApp
//
//  Created by Julio Gonzalez on 02/01/26.
//

 
import Foundation
import Combine

class PersonajesVM: ObservableObject {
    
    // MARK: - Referencia al modelo que recupera los datos
    let servicio = Modelo()
    
    // MARK: - Variable que puede ser observada para que notifique sus cambios
    @Published var personajes: [Personaje] = []
    @Published var cargando: Bool = false
    @Published var mensajeError: String?
    
    
    
    // MARK: - Interface para la vista
    func descargarPersonajes() {
        // Crea una Task para ejecutar la función asíncrona del modelo
        Task {
            // Indica que está cargando
            await MainActor.run {
                self.cargando = true
                self.mensajeError = nil
            }
            
            // Escribe un do-catch para llamar a la función
            do {
                let datosPersonajes = try await servicio.descargarPersonajes()
                
                // Cuando los datos estén listos, notifícalo en el Thread principal
                await MainActor.run {
                    self.personajes = datosPersonajes.data
                    self.cargando = false
                }
            } catch {
                // Manejo de errores
                await MainActor.run {
                    self.mensajeError = "Error al descargar personajes: \(error.localizedDescription)"
                    self.cargando = false
                }
                print("Error al descargar personajes: \(error)")
            }
        }
    }
}
