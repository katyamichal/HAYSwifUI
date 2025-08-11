//
//  FirstAppear.swift
//  HAYSwiftUI
//
//  Created by Катя on 07.08.2025.
//

import SwiftUI

struct FirstAppear: ViewModifier {
    let firstAppearAction: () -> Void
    
    @State private var hasAppeared = false
    
    init(firstAppearAction: @escaping () -> Void) {
        self.firstAppearAction = firstAppearAction
        self.hasAppeared = hasAppeared
    }
    
    func body(content: Content) -> some View {
        content.onAppear() {
            if !hasAppeared {
                hasAppeared = true
                firstAppearAction()
            } else {
                
            }
        }
    }
}
