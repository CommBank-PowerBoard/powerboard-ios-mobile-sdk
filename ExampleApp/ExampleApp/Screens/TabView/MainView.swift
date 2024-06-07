//
//  MainView.swift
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

struct MainView: View {

    @State private var selection: Int = 0

    init() {
        UITabBar.appearance().backgroundColor = .white
    }

    var body: some View {
        TabView(selection: $selection) {
            CheckoutView()
                .tabItem {
                    Label("Checkout", image: selection == 0 ? "cart-active" : "cart")
                }.tag(0)

            WidgetsView()
                .tabItem {
                    Label("Widgets", image: selection == 1 ? "grid-layout-active" : "grid-layout")
                }.tag(1)

            StyleView()
                .tabItem {
                    Label("Style", image: selection == 2 ? "paintbucket-active" : "paintbucket")
                }.tag(2)
                .toolbarBackground(Color.white, for: .tabBar)

            SettingsView()
                .tabItem {
                    Label("Settings", image: selection == 3 ? "cog-active" : "cog")
                }.tag(3)
        }
        .toolbarBackground(Color.red, for: .tabBar)
        .accentColor(.black)
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}
