//
//  ProductsTableViewCell.swift
//  products-sample
//
//  Created by Ranadheer on 21/10/25.
//

import UIKit

class ProductsTableViewCell: UITableViewCell {

    @IBOutlet weak var lbl_desc: UILabel!
    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var img_product: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
