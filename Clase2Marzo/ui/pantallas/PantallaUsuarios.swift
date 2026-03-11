//
//  PantallaUsuarios.swift
//  Clase2Marzo
//
//  Created by alumno on 3/11/26.
//

import SwiftUI

struct PantallaUsuarios: View {
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("Usuarios Registrados")
                    .font(.headline)
                    .padding(.top)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(controlador.usuarios) { usuario in
                            
                            NavigationLink {
                                DetalleUsuarioView(usuario: usuario)
                            } label: {
                                VStack(spacing: 10) {
                                    EtiquetaUsuarioPerfil(usuario: usuario)
                                        .frame(width: 150, height: 180)
                                }
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(12)
                                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 200)
                
                Spacer()
                
                NavigationLink {
                    RegistrarUsuario()
                } label: {
                    Label("Agregar Nuevo Usuario", systemImage: "person.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .navigationTitle("Usuarios")
            .background(Color.gray.opacity(0.05))
        }
    }
}

#Preview {
    PantallaUsuarios()
        .environment(ControladorGeneral())
}
