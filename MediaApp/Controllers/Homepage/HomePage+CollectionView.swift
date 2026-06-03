/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

extension MediaRowTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int{
        print(dataForCVu.count)
        return dataForCVu.count
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionViewInTVu.dequeueReusableCell(withReuseIdentifier: "HomePageCVuCell", for: indexPath) as? MediaCVuCell else {
            
            return MediaCVuCell ()
            
        }
        let image = dataForCVu[indexPath.row].name
        print(image)
        cell.configure(image: image)
        
        return cell
    }
}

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
extension MediaRowTVuCell{
    
    func setupTableView(){
        
        collectionViewInTVu.delegate = self
        collectionViewInTVu.dataSource = self
        
    }
    
    func registerCVuCell(){
        
        let nib = UINib(nibName: "HomePageCVuCell", bundle: nil)
        collectionViewInTVu.register(nib, forCellWithReuseIdentifier: "HomePageCVuCell")
    }
    
}

