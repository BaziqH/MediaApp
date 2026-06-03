/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class ThumbnailCVuCell: UICollectionViewCell {
    @IBOutlet var exploreImage: UIImageView!
    
    var image = UIImage()

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    public func configure(with image: String){
        
        if let loadedImage = UIImage(named: image) {
            self.image = loadedImage
        } else {
            print("Image \(image) not found!")
        }

        exploreImage.image = self.image
        
        let displayedSize = exploreImage.frame.size
        print("Image view size: \(displayedSize)")
        
    }

}
