//
//  StyleView.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 18.07.2023..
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

struct StyleView: View {

    @ObservedObject var viewModel = StyleVM()
    @Environment(\.colorScheme) var colorScheme

    init() {
        styleNavigation()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    sectionTitle("Colours")
                    colorListView

                    divider

                    sectionTitle("Font")
                    PickerView(entries: viewModel.allFontNames, selected: viewModel.fontName, placeholder: "Select Font", onSelection: { fontName in
                        viewModel.fontName = fontName

                    })
                    divider

                    sectionTitle("Design")
                    HStack {
                        designTextView(title: "Corner", text: $viewModel.cornerRadius)
                        designTextView(title: "Padding", text: $viewModel.padding)
                        designTextView(title: "Border Width", text: $viewModel.borderWidth)
                    }
                    .padding(.trailing, 16)
                    divider

                    Button("Update styles") {
                        viewModel.saveStyle()
                    }
                    .frame(height: 48)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(Color.black)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
                .navigationTitle("Style")
            }
            .background(Color.gray.opacity(0.2))
        }
        .foregroundColor(.black)
        .onChange(of: colorScheme) { newValue in
            viewModel.colorSchemeChangedTo(newValue)
        }
    }

    private var divider: some View {
        Rectangle()
            .foregroundColor(Color.black)
            .frame(height: 1).padding(.vertical, 15)
            .padding(.horizontal, 16)
    }

    private func sectionTitle(_ title: String) -> some View {
        HStack(alignment: .center, spacing: 16) {
            Text(title)
                .font(.title)
            Spacer()
        }
        .padding(16)
    }

    private var colorListView: some View {
        VStack {
            colorFieldView(title: "Primary", text: $viewModel.primaryColorHex)
            colorFieldView(title: "On Primary", text: $viewModel.onPrimaryColorHex)
            colorFieldView(title: "Text", text: $viewModel.textColorHex)
            colorFieldView(title: "Success", text: $viewModel.successColorHex)
            colorFieldView(title: "Error", text: $viewModel.errorColorHex)
            colorFieldView(title: "Background", text: $viewModel.backgroundColorHex)
            colorFieldView(title: "Placeholder", text: $viewModel.placeholderColorHex)
        }
    }

    private func colorFieldView(title: String, text: Binding<String>) -> some View {
        VStack {
            HStack {
                Text(title)
                    .padding(.leading, 16)
                    .padding(.bottom, -4)
                Spacer()
            }
            HStack {
                ZStack {
                    Rectangle()
                        .frame(height: 40)
                        .foregroundColor(Color.white)
                        .padding(.leading, 16)

                    TextField(title, text: text)
                        .frame(height: 40)
                        .background(Color.white)
                        .padding(.leading, 32)
                }

                Rectangle()
                    .frame(width: 20, height: 20)
                    .foregroundColor(Color(hex: "#\(text.wrappedValue)"))
                    .padding(16)
            }
        }
    }

    private func designTextView(title: String, text: Binding<String>) -> some View {
        VStack {
            HStack {
                Text(title)
                    .padding(.leading, 16)
                    .padding(.bottom, -4)
                Spacer()
            }
            HStack {
                ZStack {
                    Rectangle()
                        .frame(height: 40)
                        .foregroundColor(Color.white)
                        .padding(.leading, 16)

                    TextField(title, text: text)
                        .frame(height: 40)
                        .background(Color.white)
                        .padding(.leading, 32)
                }
            }
        }
    }

    private func styleNavigation() {
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.black]
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor.black]
        UINavigationBar.appearance().barTintColor = .white
    }
}

struct StyleView_Previews: PreviewProvider {
    static var previews: some View {
        StyleView()
    }
}
