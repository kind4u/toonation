//
//  toonationApp.swift
//  toonation
//
//  Created by 박시형 on 4/27/26.
//

import SwiftUI

@main
struct toonationApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(
                viewModel: ProductListViewModel(
                    fetchProductsUseCase: FetchProductsUseCase(
                        repository: ProductRepository()
                    )
                )
            )
        }
    }
}
