//
//  ProductViewModel.swift
//  products-sample
//
//  Created by Ranadheer on 21/10/25.
//

import Foundation


class ProductViewModel {
    
    var storeProduct: [ProductModel] = []
    var errorMessage: String? = nil
    
    func getProductData() async {
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            errorMessage = "Invalid URL"
            return
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let response = response as? HTTPURLResponse,
                  (200...299).contains(response.statusCode) else {
                throw URLError(.badServerResponse)
            }
            
            let decodingData = try JSONDecoder().decode([ProductModel].self, from: data)
            storeProduct = decodingData
            errorMessage = nil
        } catch {
            errorMessage = "Failed \(error.localizedDescription)"
        }
    }
    
}

