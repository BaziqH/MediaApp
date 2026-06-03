//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

//MARK: - COLLECTION VIEW
extension ExploreVC: UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imageData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ThumbnailCVuCell", for: indexPath) as! ThumbnailCVuCell
        
        cell.configure(with: imageData[indexPath.row])
        return cell
    }
}
//MARK: - COLLECTION VIEW FLOW LAYOUT
extension ExploreVC: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
    
        let spacing: CGFloat = 5
        let width = ((collectionView.frame.width) / 3 ) - spacing
        return CGSize(width: width, height: width)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }
}
//MARK: - SETUP COLLECTION VIEW
extension ExploreVC{
    func setupCollectionView(){
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    func registerCollectionNibs(){
        let nib = UINib(nibName: "ThumbnailCVuCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "ThumbnailCVuCell")
    }
}
