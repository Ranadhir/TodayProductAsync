//
//  ViewController.swift
//  products-sample
//
//  Created by Ranadheer on 21/10/25.
//

import UIKit

class ViewController: UIViewController {

    let viewModel = ProductViewModel()
    @IBOutlet weak var productTableview: UITableView!
    
    private var products: [ProductModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        declaringTableView()
        apiCall()
    }
    
    
    func declaringTableView() {
        productTableview.estimatedRowHeight = 100
        productTableview.estimatedRowHeight = UITableView.automaticDimension
        productTableview.dataSource = self
        // Fix nib/class name to match ProductsTableViewCell
        productTableview.register(UINib(nibName: "ProductsTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductsTableViewCell")
        
    }
    
    //MAKE: API CALL
    
    func apiCall() {
        Task {
            await viewModel.getProductData()
            
            await MainActor.run {
                if let errorMessage = viewModel.errorMessage {
                    print("Error: \(errorMessage)")
                } else {
                    self.products = viewModel.storeProduct
                    print("loaded:\(self.products.count) products")
                    self.productTableview.reloadData()
                }
            }
        }
    }
    
    private func loadImage(from url: URL, completion: @escaping(UIImage?) -> Void) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil, let image = UIImage(data: data) else {
                completion(nil)
                return
            }
            completion(image)
        }.resume()
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ProductsTableViewCell", for: indexPath) as? ProductsTableViewCell else {
            return UITableViewCell()
        }
        
        let datProd = products[indexPath.row]
        cell.lbl_title.text = datProd.title
        cell.lbl_desc.text = datProd.description
        
        if let imageURL = URL(string: datProd.image) {
            loadImage(from: imageURL) { image in
                DispatchQueue.main.async {
                    if let updateCell = tableView.cellForRow(at: indexPath) as? ProductsTableViewCell {
                        updateCell.img_product.image = image
                    }
                }
            }
        }
        cell.img_product.image = imageFromBase64(datProd.image)
        
        return cell
    }
    
   
}


