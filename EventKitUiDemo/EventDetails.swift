//
//  EventDetails.swift
//  EventKitUiDemo
//
//  Created by Luiz Seibel on 26/09/24.
//

import Foundation

struct EventDetails {
    var title: String
    var startDate: Date
    var timeZone: TimeZone
    var location: String
    var notes: String
    
    // Inicializador com valores padrão para facilitar a criação de eventos
    init(title: String = "Novo Evento",
         startDate: Date = Date(),
         timeZone: TimeZone = TimeZone.current,
         location: String = "Local indefinido",
         notes: String = "") {
        self.title = title
        self.startDate = startDate
        self.timeZone = timeZone
        self.location = location
        self.notes = notes
    }
}
