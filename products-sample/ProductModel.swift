//
//  ProductModel.swift
//  products-sample
//
//  Created by Ranadheer on 21/10/25.
//

import Foundation

struct ProductModel: Codable {
    let id: Int
    let title: String
    let description: String
    let image: String
}
