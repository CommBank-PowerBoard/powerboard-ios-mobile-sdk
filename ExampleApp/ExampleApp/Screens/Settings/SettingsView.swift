//
//  SettingsView.swift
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

struct SettingsView: View {

    @ObservedObject var viewModel = SettingsVM()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    sectionTitle("Environment")
                    HStack {
                        Text(viewModel.getSelectedEnvironmentEndpoint())
                            .padding(.horizontal, 16)
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    PickerView(entries: viewModel.getProjectEnvironmentNames(), selected: viewModel.selectedEnvironment, placeholder: "Select environment", onSelection: { selectedEnvironment  in
                        viewModel.selectedEnvironment = selectedEnvironment
                    })
                    divider

                    sectionTitle("Secret Key")
                    secretKeyField(text: $viewModel.secretKey)
                    divider

                    sectionTitle("Language")
                    PickerView(entries: viewModel.languages, selected: viewModel.selectedLanguage, placeholder: "Language") { language in
                        viewModel.selectedLanguage = language
                    }
                    divider

                }
                .navigationTitle("Settings")
            }
            .background(Color.gray.opacity(0.2))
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

    private func secretKeyField(text: Binding<String>) -> some View {
        VStack {
            ZStack {
                Rectangle()
                    .frame(height: 40)
                    .foregroundColor(Color.white)
                    .padding(.horizontal, 16)

                TextField("Secret Key", text: text)
                    .frame(height: 40)
                    .background(Color.white)
                    .padding(.leading, 32)
                    .padding(.trailing, 64)

                HStack {
                    Spacer()
                    Button(action: {
                        viewModel.copySecretKey()
                    }) {
                        Image("clone")
                            .padding(.horizontal, 32)
                    }
                }
            }
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
