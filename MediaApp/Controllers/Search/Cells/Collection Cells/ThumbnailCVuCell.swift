/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class ThumbnailCVuCell: UICollectionViewCell {
    //MARK: - OUTLETS
    @IBOutlet weak var exploreImage: UIImageView!
    //MARK: - VARIABLE
    var image = UIImage()

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    //MARK: - CONFIGURE CELLS
    public func configure(with image: String){
        if let loadedImage = UIImage(named: image) {
            self.image = loadedImage
        } else {
            print("Image \(image) not found!")
        }
        exploreImage.image = self.image
        let displayedSize = exploreImage.frame.size
    }

}
