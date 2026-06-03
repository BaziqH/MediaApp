/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class SearchRowTVuCell: UITableViewCell {
//MARK: - OUTLET
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var uiimage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        uiimage.layoutIfNeeded()
        let minSize = min(uiimage.bounds.width, uiimage.bounds.height)
        let radius = CGFloat(12)
        if uiimage.layer.cornerRadius != radius {
            uiimage.layer.cornerRadius = radius
            uiimage.clipsToBounds = true
        }
    }

    
    func configure(withimage image: String, andlabel label: String){
        
        print(image)
        
        if let searchImage = UIImage(named: image) {
            uiimage.image = searchImage
        }
        else {
            uiimage.image = UIImage(named: "me")
        }
        
        self.label.text = label
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
}
