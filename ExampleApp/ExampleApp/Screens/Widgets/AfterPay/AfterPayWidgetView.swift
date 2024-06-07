//
//  AfterPayWidgetView.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 19.02.2024..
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
import MobileSDK

struct AfterPayWidgetView: View {

    @StateObject private var viewModel = AfterPayWidgetVM()

    var body: some View {
        NavigationStack {
            ScrollView {
                AfterPayWidget(configuration: viewModel.getAfterpayConfig(),
                               afterPayToken: { onAfterPayButtonTap in
                    viewModel.initializeWalletCharge(completion: onAfterPayButtonTap)
                }, buttonWidth: 360.0) { result in
                    switch result {
                    case .success(let chargeData): viewModel.handleSuccess(chargeData)
                    case .failure(let error): viewModel.handleError(error: error)
                    }
                }
                .padding()
            }
            .alert(viewModel.alertTitle, isPresented: $viewModel.showAlert, actions: {}, message: {
                Text(viewModel.alertMessage)
            })
        }
    }
}

struct AfterPayWidgetView_Previews: PreviewProvider {
    static var previews: some View {
        AfterPayWidgetView()
    }
}
