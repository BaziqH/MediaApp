//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class OptionsCVuCell: UICollectionViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var buttonView: DesignableView!
    @IBOutlet weak var buttonStackView: UIStackView!
    @IBOutlet weak var dropdownButton: UIImageView!
    @IBOutlet weak var buttonLabel: UILabel!
    //MARK: - VARIABLES
    var dropdownHidden: Bool = true
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    //MARK: - CONFIGURE CELL
    func configure(label: String, hidden: Bool){
        buttonLabel.text = label
        dropdownButton.isHidden = hidden
    }
}
