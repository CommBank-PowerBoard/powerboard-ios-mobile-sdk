//
//  BottomSheetView.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 26.12.2023..
//  Copyright © 2024 Paydock Ltd.
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation
//  files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy,
//  modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom
//  the Software is furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE
//  WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
//  IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
//  WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE
//  OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
//

import SwiftUI

struct BottomSheetView<Content: View>: View {

    @ViewBuilder private let content: Content
    @Binding var isPresented: Bool
    @State private var sheetHeight: CGFloat = .zero

    public init(isPresented: Binding<Bool>, @ViewBuilder content: () -> Content) {
        self._isPresented = isPresented
        self.content = content()
    }

    var body: some View {
        Text("")
            .sheet(isPresented: $isPresented) {
                VStack {
                    headerView
                    content
                        .padding(.top, 20)
                        .overlay {
                            GeometryReader { geometry in
                                Color.clear.preference(key: InnerHeightPreferenceKey.self, value: geometry.size.height)
                            }
                        }
                        .onPreferenceChange(InnerHeightPreferenceKey.self) { newHeight in
                            sheetHeight = newHeight + 80
                        }
                        .presentationDetents([.height(sheetHeight)])
                        .interactiveDismissDisabled(false)
                        .scrollDisabled(false)
                    Spacer()
                }
                .background(.white)
            }
    }

    private var headerView: some View {
        HStack {
            Spacer()
            Button {
                isPresented = false
            } label: {
                Image("round-btn")
                    .foregroundColor(.black)
            }
            .padding(.top, 60)
            .padding(.trailing, 16)
        }
    }
}

struct BottomSheetView_Previews: PreviewProvider {

    static var previews: some View {
        BottomSheetView(isPresented: .constant(true)) {
            Text("Bottom sheet content")
        }
    }

}
