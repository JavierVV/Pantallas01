//
//  PantallaUsuariosDetalle.swift
//  Clase2Marzo
//
//  Created by alumno on 3/11/26.
//

import SwiftUI

struct DetalleUsuarioView: View {
    var usuario: Usuario
    
    var body: some View {
        VStack(spacing: 20) {
            EtiquetaUsuarioPerfil(usuario: usuario)
            
            Text("Nombre: \(usuario.nombre)")
                .font(.title2)
                .bold()
            
            Text("Apodo: \(usuario.apodo ?? "Sin apodo")")
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text("Edad: \(usuario.edad)")
                .font(.headline)
                .foregroundColor(.secondary)
            
            if let insta = usuario.instagram {
                Text("Instagram: \(insta)")
                    .font(.headline)
                    .foregroundColor(.blue)
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Perfil")
    }
}

#Preview {
    DetalleUsuarioView(usuario: Usuario(
        nombre: "Robert",
        edad: 25,
        apodo: "robert_dev",
        instagram: "@robert.dev",
        conectado: true
    ))
}
