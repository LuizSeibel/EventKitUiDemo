//
//  EventKitUiRepresentable.swift
//  EventKitUiDemo
//
//  Created by Luiz Seibel on 26/09/24.
//

import Foundation
import SwiftUI
import EventKitUI

class EventKitUiHandlerDelegate: NSObject, EKEventEditViewDelegate {
    func eventEditViewController(_ controller: EKEventEditViewController, didCompleteWith action: EKEventEditViewAction) {
        // Lógica para lidar com ações de cancelamento, salvamento ou exclusão
        switch action {
        case .canceled:
            print("Edição do evento cancelada")
        case .saved:
            print("Evento salvo com sucesso")
        case .deleted:
            print("Evento deletado")
        @unknown default:
            print("Ação desconhecida")
        }
        controller.dismiss(animated: true, completion: nil)
    }
}

struct EventKitUiRepresentable: UIViewControllerRepresentable {
    var eventHandler = EventKitUiHandler()
    var delegate = EventKitUiHandlerDelegate()

    func makeUIViewController(context: Context) -> EKEventEditViewController {
        let controller = EKEventEditViewController()
        controller.event = eventHandler.event
        controller.eventStore = eventHandler.store
        controller.editViewDelegate = delegate
        
        return controller
    }
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        ()
    }
}
