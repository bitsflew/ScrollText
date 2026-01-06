//
//  ScrollText.swift
//  ScrollText
//
//  Created by Henk on 19/11/2025.
//

import SwiftUI

enum DisplayMode {
    case text(String)
    case color
}

struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
        value = nextValue()
    }
}

extension View {
    func measureSize(_ onChange: @escaping (CGSize) -> Void) -> some View {
        background(
            GeometryReader { geo in
                Color.clear
                    .preference(key: SizePreferenceKey.self, value: geo.size)
            }
        )
        .onPreferenceChange(SizePreferenceKey.self, perform: onChange)
    }
}

struct ScrollText: View {
    let text: String
    let minPadding = 8.0
    let duration: CGFloat

    @State
    var textSize = CGSize(width: 0, height: 0)
    @State
    var offset: CGFloat = 0
    @State
    var itemCount: Int = 0

    var body: some View {
        GeometryReader { geo in
            GeometryReader { geo in
                TimelineView(.animation) { timeline in
                    let time = timeline.date.timeIntervalSinceReferenceDate

                    let t = time.truncatingRemainder(dividingBy: duration) / duration
                    let x = t * -geo.size.width

                    Canvas { context, _ in
                        for index in 0 ..< itemCount * 2 {
                            context.draw(
                                Text(text),
                                at: CGPoint(x: x + offset * CGFloat(index), y: 0),
                                anchor: .topLeading
                            )
                        }
                    }
                    .background {
                        Text(text)
                            .measureSize { size in
                                DispatchQueue.main.async {
                                    textSize = size
                                    itemCount = Int(min(Double(geo.size.width) / (textSize.width + minPadding), 4))
                                    offset = geo.size.width / CGFloat(itemCount)
                                }
                            }
                            .hidden()
                    }
                    .background(Color(hue: t, saturation: 1, brightness: 1))
                }
            }
        }
    }
}

#Preview {
    ScrollText(
        text: "Hello  World!",
        duration: 10
    )
}
