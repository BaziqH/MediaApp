/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class MediaCVuCell: UICollectionViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var posterImage: UIImageView!
    //MARK: - NIB CYCLE
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    //MARK: - CONFIGURE CELL
    func configure(image: String){
        let imageToSet = UIImage(named: image)
        posterImage.image = imageToSet
    }
}
