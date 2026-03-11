//
//  perfil_usuario_chiquito.swift
//  Clase2Marzo
//
//  Created by alumno on 3/6/26.
//

import SwiftUI

struct EtiquetaUsuarioPerfil: View {
    
    var usuario: Usuario
    
    var body: some View {
        VStack{
            
            Text("Esta conectado:")
            
            ZStack(alignment: .bottom){
                
                Image("gallo_con_tenis")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                    .clipShape(Circle())
                
                HStack{
                    
                    Text(usuario.apodo ?? "anonimo")
                        .foregroundStyle(Color.purple)
                    
                    Circle()
                        .frame(width: 15)
                        .foregroundStyle(
                            usuario.conectado ? Color.green : Color.red
                        )
                }
            }
        }
        .padding(15)
        .background(Color.gray)
        .cornerRadius(25)
    }
}
