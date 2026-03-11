//
//  error_en_campo_ui.swift
//  Clase2Marzo
//
//  Created by alumno on 3/6/26.
//

enum NivelesDeError{
    case gravisimo
    case advertencia
    case bien
}

struct ErrorUI{
    let campo: String
    let error: String
    let nivel_de_error: NivelesDeError
}
