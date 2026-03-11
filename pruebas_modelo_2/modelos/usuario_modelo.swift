//
//  usuario.swift
//  Clase2Marzo
//
//  Created by alumno on 3/2/26.
//

import Foundation

struct Usuario: Identifiable {

    let id = UUID()
    var nombre: String
    var edad: Int
    var apodo: String?
    var instagram: String?
    var conectado: Bool = true
    
}
