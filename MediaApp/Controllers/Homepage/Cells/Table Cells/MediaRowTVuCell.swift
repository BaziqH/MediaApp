/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class MediaRowTVuCell: UITableViewCell {
    //MARK: - OUTLETS
    @IBOutlet weak var collectionViewInTVu: UICollectionView!
    //MARK: - VARIABLES
    var dataForCVu: [MovieData] = [] {
        didSet{
            collectionViewInTVu.reloadData()
        }
    }
    //MARK: - NIB CYCLE
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupTableView()
        registerCVuCell()
    }
}
//MARK: - COLLECTION VIEW
extension MediaRowTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int{
        return dataForCVu.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadMediaRowTVuCell(indexPath)
    }
}
//MARK: - COLLECTION VIEW FLOW LAYOUT
extension MediaRowTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width / 2, height: (collectionView.frame.width / 2 ) * 1.5)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
}
//MARK: - LOAD CELLS
extension MediaRowTVuCell{
    func loadMediaRowTVuCell(_ indexPath: IndexPath)->UICollectionViewCell{
        guard let cell = collectionViewInTVu.dequeueReusableCell(withReuseIdentifier: "MediaCVuCell", for: indexPath) as? MediaCVuCell else {
            return MediaCVuCell()
        }
        let image = dataForCVu[indexPath.row].name
        cell.configure(image: image)
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension MediaRowTVuCell{
    func setupTableView(){
        collectionViewInTVu.delegate = self
        collectionViewInTVu.dataSource = self
    }
    func registerCVuCell(){
        let nib = UINib(nibName: "MediaCVuCell", bundle: nil)
        collectionViewInTVu.register(nib, forCellWithReuseIdentifier: "MediaCVuCell")
    }
}
