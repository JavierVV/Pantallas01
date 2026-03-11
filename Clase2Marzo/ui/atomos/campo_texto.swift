//
//  campo_texto.swift
//  Clase2Marzo
//
//  Created by alumno on 3/6/26.
//

import SwiftUI

struct CampoTexto: View {
    @Binding var entrada: String
    
    var placeholder: String
    
    var error: ErrorUI?
    var id: String
    
    var body: some View {
        TextField(placeholder, text: $entrada)
        
        if(error?.campo == id){
            switch error!.nivel_de_error {
            case .gravisimo:
                Text(error!.error)
                    .foregroundStyle(Color.red)
                
            case .advertencia:
                Text(error!.error)
                    .foregroundStyle(Color.yellow)
                
            case .bien:
                Text("")
            }
            Text(error!.error)
        }
    }
}
