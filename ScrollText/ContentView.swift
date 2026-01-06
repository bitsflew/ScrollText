//
//  ContentView.swift
//  ScrollText
//
//  Created by Henk on 17/11/2025.
//

import SwiftUI

struct ContentView: View {
    @State
    var text: String = ""
    
    @State
    var fontName: String = ""
    
    @State
    var fontSize = 20.0
    
    @State
    var detected = true
    
    @State
    var hue: CGFloat = 0.0
    
    @State
    var isAnimating = false
    
    var body: some View {
        VStack {
            ScrollText(
                text: text,
                duration: 60
            )
           
            .font(.custom(fontName, size: fontSize))
            .foregroundStyle(.white)
            .frame(width: 600, height: 100)
            .border(Color.white)
            .animation(
                isAnimating
                    ? .linear(duration: 5).repeatForever(autoreverses: false)
                    : .none,
                value: hue
            )
            
            Group {
                TextField("text", text: $text)
                
                FontPicker(selectedFontName: $fontName)
                
                Toggle("Enable Background Animation", isOn: $isAnimating)
                    .padding(.horizontal)
            }
         }
    }
}

#Preview {
    ContentView()
}
