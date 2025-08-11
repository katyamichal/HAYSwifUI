//
//  Extens+View.swift
//  HAYSwiftUI
//
//  Created by Катя on 07.08.2025.
//

import SwiftUI

public extension View {
    func onFirstAppear(_ action: @escaping () -> Void) -> some View {
        self.modifier(FirstAppear(firstAppearAction: action))
    }
}
