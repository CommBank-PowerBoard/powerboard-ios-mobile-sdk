//
//  ActivityIndicatorModifier.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 05.01.2024..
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

struct ActivityIndicatorModifier: AnimatableModifier {
    var isLoading: Bool
    @State private var hostingController: UIHostingController<ActivityIndicator>? = nil

    init(isLoading: Bool) {
        self.isLoading = isLoading
    }

    func body(content: Content) -> some View {
        ZStack {
            ZStack(alignment: .bottom) {
                content
                if isLoading  {
                    VStack {}
                        .onAppear {
                            showIndicator()
                        }
                        .onDisappear {
                            dismissIndicator()
                        }
                }
            }
        }
    }

    func showIndicator() {
        let activityIndicator = ActivityIndicator(isAnimating: .constant(true), style: .large)

        hostingController = UIHostingController(rootView: activityIndicator)
        hostingController?.view.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        hostingController?.view.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        hostingController?.view.alpha = 0

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.addSubview(hostingController!.view)
            hostingController?.view.center.x = window.center.x
        }

        UIView.animate(withDuration: 0.3) {
            hostingController?.view.alpha = 1
        }
    }

    func dismissIndicator() {
        UIView.animate(withDuration: 0.3, animations: {
            hostingController?.view.alpha = 0
        }, completion: { _ in
            hostingController?.view.removeFromSuperview()
            hostingController = nil
        })
    }
}
