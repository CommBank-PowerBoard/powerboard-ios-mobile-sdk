//
//  WidgetsView.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 05.07.2023..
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

struct WidgetsView: View {

    @StateObject private var viewModel = WidgetsVM()

    init() {
        styleNavigation()
    }

    var body: some View {
        NavigationStack {
            List {
                stylizedNavigationLink(destination: CardDetailsWidgetView(), title: "Card Details", subtitle: "Tokenise card details")
                stylizedNavigationLink(destination: AddressWidgetView(), title: "Address", subtitle: "Capture customer address form")
                stylizedNavigationLink(destination: ApplePayWidgetView(), title: "Apple Pay", subtitle: "Standalone Apple Pay flow")
                stylizedNavigationLink(destination: PayPalWidgetView(), title: "PayPal", subtitle: "Standalone PayPal button")
                stylizedNavigationLink(destination: GiftCardWidgetView(), title: "Gift Card", subtitle: "Standalone Gift Card form")
                stylizedNavigationLink(destination: Integrated3DSWidgetView(), title: "Integrated 3DS", subtitle: "Integrated 3DS widget")
                stylizedNavigationLink(destination: AfterPayWidgetView(), title: "Afterpay", subtitle: "Standalone Afterpay widget")
                stylizedNavigationLink(destination: MastercardWidgetView(), title: "Mastercard SRC", subtitle: "Standalone Mastercard widget")
            }
            .navigationTitle("Widgets")
            .listStyle(.plain)

        }
        .foregroundColor(.black)
    }

    func stylizedNavigationLink(destination: some View, title: String, subtitle: String) -> some View {
        return NavigationLink(destination: destination) {
            cell(title: title, subtitle: subtitle)
        }
        .listRowSeparatorTint(.black)
        .listSectionSeparator(.hidden, edges: .top)
    }

    func cell(title: String, subtitle: String) -> some View {
        HStack {
            VStack {
                HStack {
                    Text(title)
                        .font(.title2)
                        .padding(.vertical, 6)
                    Spacer()
                }

                HStack {
                    Text(subtitle)
                        .foregroundColor(.gray)
                        .padding(.bottom, 6)
                    Spacer()
                }

            }
            Spacer()
        }
        .listRowBackground(Color(hex: "#EAE0D7"))
    }

    private func styleNavigation() {
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.black]
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor.black]
        UINavigationBar.appearance().barTintColor = .white
    }

}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        WidgetsView()
    }
}
