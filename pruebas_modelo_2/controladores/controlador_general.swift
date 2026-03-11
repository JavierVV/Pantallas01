//
//  controlador_general.swift
//  Clase2Marzo
//
//  Created by alumno on 3/2/26.
//

import SwiftUI

@Observable
class ControladorGeneral {

    public var mensajes: [Mensaje]
    public var usuarios: [Usuario]
    
    init() {
        mensajes = mensajes_falsos
        usuarios = usuarios_falsos
    }
    
    func agregar_mensajes() {
        mensajes.append(
            Mensaje(
                texto: "mensaje de: \(mensajes.count + 1)",
                id_usuario: nil
            )
        )
    }
    
    func agregar_usuarios(_ usuario_nuevo: Usuario) {
        usuarios.append(usuario_nuevo)
    }
}
