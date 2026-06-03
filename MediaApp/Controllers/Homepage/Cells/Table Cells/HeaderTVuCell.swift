//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class HeaderTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var optionsCollectionView: UICollectionView!
    //MARK: - VARIABLES
    var options = ["Series", "Movies", "Categories"]
    //MARK: - NIB CYCLE
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        registerNIbs()
//         Initialization code
        if let layout = optionsCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        }
    }
}
//MARK: - COLLECTION VIEW
extension HeaderTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        options.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadHeaderTVuCell(indexPath)
    }
}
extension HeaderTVuCell: UICollectionViewDelegateFlowLayout{
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        CGSize(width: collectionView.frame.width/3, height: 60)
//    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        0
    }
}
//MARK: - LOAD CELLS
extension HeaderTVuCell{
    func loadHeaderTVuCell(_ indexPath: IndexPath)->UICollectionViewCell{
        guard let cell = optionsCollectionView.dequeueReusableCell(withReuseIdentifier: "OptionsCVuCell", for: indexPath) as? OptionsCVuCell else {
            return OptionsCVuCell()
        }
        let arrowHidden = !(options[indexPath.row] == "Categories")
        cell.configure(label: options[indexPath.row], hidden: arrowHidden)
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension HeaderTVuCell{
    func setupCollectionView(){
        optionsCollectionView.delegate = self
        optionsCollectionView.dataSource = self
    }
    func registerNIbs(){
        let nib = UINib(nibName: "OptionsCVuCell", bundle: nil)
        optionsCollectionView.register(nib, forCellWithReuseIdentifier: "OptionsCVuCell")
    }
}
