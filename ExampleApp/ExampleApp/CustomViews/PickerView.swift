//
//  PickerView.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 25.07.2023..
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

struct PickerView: View {

    @State var entries: [String]
    @State var selected: String
    @State var placeholder: String

    var onSelection: (String) -> Void

    var body: some View {
        VStack {
            Menu {
                ForEach(entries, id: \.self) { client in
                    Button(client) {
                        self.selected = client
                        onSelection(selected)
                    }
                }
            } label: {
                VStack {
                    ZStack {
                        Rectangle()
                            .frame(height: 40)
                            .foregroundColor(Color.white)
                            .padding(.horizontal, 16)

                        HStack {
                            Text(selected.isEmpty ? placeholder : selected)
                                .foregroundColor(.black)
                                .padding(.leading, 32)
                                .font(.custom(selected, size: 14))
                            Spacer()
                            Image("angle-down")
                                .padding(.trailing, 32)
                        }
                    }
                }
            }
        }
    }
}

struct PickerView_Previews: PreviewProvider {
    static var previews: some View {
        PickerView(entries: ["Font 1, Font 2"], selected: "", placeholder: "Select something", onSelection: {_ in })
    }
}
