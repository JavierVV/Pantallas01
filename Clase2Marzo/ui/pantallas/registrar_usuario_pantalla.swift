//
//  registrar_usuario_pantalla.swift
//  Clase2Marzo
//
//  Created by alumno on 3/2/26.
//
import SwiftUI

enum CampoRegistrarUsuario: String {
    case nombre = "nombre"
    case apodo = "apodo"
    case edad = "edad"
    case instagram = "instagram"
}

struct RegistrarUsuario: View {
    
    @Environment(ControladorGeneral.self) var controlador
    @Environment(\.dismiss) var dismiss
    
    @State var nombre: String = ""
    @State var apodo: String = ""
    @State var edad: String = ""
    @State var instagram: String = ""
    
    @State var error: ErrorUI? = nil
    
    var body: some View {
        
        NavigationStack {
            
            Form {
                
                Section("Datos del usuario") {
                    
                    CampoTexto(
                        entrada: $nombre,
                        placeholder: "Nombre",
                        error: error,
                        id: CampoRegistrarUsuario.nombre.rawValue
                    )
                    
                    CampoTexto(
                        entrada: $apodo,
                        placeholder: "Apodo",
                        error: error,
                        id: CampoRegistrarUsuario.apodo.rawValue
                    )
                    
                    CampoTexto(
                        entrada: $edad,
                        placeholder: "Edad",
                        error: error,
                        id: CampoRegistrarUsuario.edad.rawValue
                    )
                    
                    CampoTexto(
                        entrada: $instagram,
                        placeholder: "Instagram",
                        error: error,
                        id: CampoRegistrarUsuario.instagram.rawValue
                    )
                }
                
                Section {
                    
                    Button {
                        validar_entrada()
                    } label: {
                        Label("Agregar usuario", systemImage: "person.badge.plus")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }
                
                if let error = error {
                    Section {
                        Text(error.error)
                            .foregroundStyle(.red)
                            .font(.footnote)
                    }
                }
            }
            .navigationTitle("Registrar usuario")
        }
    }

    func validar_entrada(){
        
        if(nombre.isEmpty){
            error = ErrorUI(
                campo: CampoRegistrarUsuario.nombre.rawValue,
                error: "No ha ingresado su nombre",
                nivel_de_error: .gravisimo
            )
            return
        }
        
        if(apodo.isEmpty){
            error = ErrorUI(
                campo: CampoRegistrarUsuario.apodo.rawValue,
                error: "No ha ingresado un apodo",
                nivel_de_error: .gravisimo
            )
            return
        }
        
        if(edad.isEmpty){
            error = ErrorUI(
                campo: CampoRegistrarUsuario.edad.rawValue,
                error: "No ha ingresado su edad",
                nivel_de_error: .gravisimo
            )
            return
        }
        
        if(instagram.isEmpty){
            error = ErrorUI(
                campo: CampoRegistrarUsuario.instagram.rawValue,
                error: "No ingreso su instagram",
                nivel_de_error: .gravisimo
            )
            return
        }
        
        controlador.agregar_usuarios(crear_usuario())
        
        apodo = ""
        nombre = ""
        edad = ""
        instagram = ""
        
        dismiss()
    }

    func crear_usuario() -> Usuario{
        Usuario(
            nombre: nombre,
            edad: Int(edad) ?? 0,
            apodo: apodo,
            instagram: instagram
        )
    }
}

#Preview {
    RegistrarUsuario()
        .environment(ControladorGeneral())
}
