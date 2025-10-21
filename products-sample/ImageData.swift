//
//  ImageData.swift
//  products-sample
//
//  Created by Ranadheer on 21/10/25.
//

import UIKit

func imageFromBase64(_ base64: String) -> UIImage? {
    guard let data = Data(base64Encoded: base64, options: [.ignoreUnknownCharacters]) else {
        return nil
    }
    return UIImage(data: data)
}
