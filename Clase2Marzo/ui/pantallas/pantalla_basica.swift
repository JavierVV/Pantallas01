//
//  pantalla_basica.swift
//  Clase2Marzo
//
//  Created by alumno on 3/2/26.
//

import SwiftUI

struct PantallaBasica: View {

    @Environment(ControladorGeneral.self) var controlador

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("Esta pantalla me mueve a la siguiente opción")
                    .font(.headline)
                    .padding(.top)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(controlador.mensajes) { mensaje in
                            
                            NavigationLink {
                                Text("Esta es la pantalla del mensaje")
                                    .font(.title)
                                    .padding()
                            } label: {
                                VStack {
                                    Text("Mensaje:")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                    Text(mensaje.texto)
                                        .font(.body)
                                        .fontWeight(.medium)
                                        .foregroundColor(.primary)
                                }
                                .padding()
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(12)
                                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 130)
                
                Spacer()
                
                Button {
                    controlador.agregar_mensajes()
                } label: {
                    Label("Agregar un mensaje", systemImage: "plus.bubble")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
                
                NavigationLink {
                    RegistrarUsuario()
                } label: {
                    Text("Ir a Registrar Usuario")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .padding(.horizontal)
                
                // ✅ Nuevo NavigationLink al Paso 3
                NavigationLink {
                    PantallaUsuarios() // Tu nueva pantalla de usuarios
                } label: {
                    Label("Ver Usuarios Registrados", systemImage: "person.3.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .navigationTitle("Pantalla Básica")
        }
    }
}

#Preview {
    PantallaBasica()
        .environment(ControladorGeneral())
}
