//
//  FontPicker.swift
//  ScrollText
//
//  Created by Henk on 19/11/2025.
//

import SwiftUI

struct FontPicker: View {
    @Binding var selectedFontName: String

    private var fontNames: [String] {
        #if os(iOS)
        UIFont.familyNames.sorted()
        #else
        NSFontManager.shared.availableFontFamilies.sorted()
        #endif
    }

    var body: some View {
        Picker("Font", selection: $selectedFontName) {
            ForEach(fontNames, id: \.self) { name in
                Text(name)
                    .font(.custom(name, size: 16))
                    .tag(name)
            }
        }
    }
}
