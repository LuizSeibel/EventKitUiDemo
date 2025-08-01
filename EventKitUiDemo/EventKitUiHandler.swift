//
//  EventKitUiHandler.swift
//  EventKitUiDemo
//
//  Created by Luiz Seibel on 26/09/24.
//

import Foundation
import EventKitUI

class EventKitUiHandler{
    let store = EKEventStore()
    
    var event: EKEvent?
    
    init() {
        createEvent(details: EventDetails())
    }
    
    func createEvent(details: EventDetails) {
        event = EKEvent(eventStore: store)
            
        if let event = event {
            event.title = details.title
            event.startDate = details.startDate
            event.timeZone = details.timeZone
            event.location = details.location
            event.notes = details.notes
        }
    }
}
