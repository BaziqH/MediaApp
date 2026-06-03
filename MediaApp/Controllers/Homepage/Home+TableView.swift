/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

//MARK: - TABLE VIEW
extension HomeVC: UITableViewDelegate, UITableViewDataSource{
    func loadData(){
        data = [
            SectionData(sectionName: "Action",
                        movieList: [MovieData(name: "Spiderman 3"),
                                    MovieData(name: "Spiderman 2"),
                                    MovieData(name: "Spiderman 4"),
                                    MovieData(name: "Spiderman 4"),
                                    MovieData(name: "Spiderman 4")
                                   ]
                       ),
            SectionData(sectionName: "Comedy",
                        movieList: [MovieData(name: "Hangover"),
                                    MovieData(name: "Home Alone"),
                                    MovieData(name: "Home Alone"),
                                    MovieData(name: "Dhamaal"),
                                    MovieData(name: "Hera Pheri")
                                   ]
                       ),
            SectionData(sectionName: "Thriller",
                        movieList: [MovieData(name: "Troy"),
                                    MovieData(name: "Beverly"),
                                    MovieData(name: "It 2"),
                                    MovieData(name: "It"),
                                    MovieData(name: "Seven")
                                   ]
                       ),
        ]
    }
    //MARK: NUMBER OF SECTIONS
    //DATA CELLS + ONE POSTER CELL + ONE COLLECTION VIEW OPTIONS CELL
    func numberOfSections(in tableView: UITableView) -> Int {
        return data.count + 2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print(indexPath.row)
        if indexPath.section == 0{
            return loadHeaderTVuCell(indexPath)
        } else if indexPath.section == 1{
            return loadPosterTVuCell(indexPath)
        } else {
            return loadMediaRowTVuCell(indexPath)
        }
    }
    //MARK: - HEIGHT FOR ROWS
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 {
            return 70
        }else if indexPath.section == 1{
            return HomePageTVu.frame.width
        }
        return (HomePageTVu.frame.width / 2) * 1.5
    }
    //MARK: - HEADER SECTION DELEGATES
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section >= 2{
            return loadSectionHeaderTVu(section - 2)
        }
        return nil
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section >= 2 {
            return UITableView.automaticDimension
        }
        return .leastNormalMagnitude
    }
}
//MARK: - LOAD CELLS
extension HomeVC{
    func loadHeaderTVuCell(_ indexPath: IndexPath)->UITableViewCell{
        guard let cell = HomePageTVu.dequeueReusableCell(withIdentifier: "HeaderTVuCell", for: indexPath) as? HeaderTVuCell else {
            return HeaderTVuCell()
        }
        return cell
    }
    func loadPosterTVuCell(_ indexPath: IndexPath)->UITableViewCell{
        guard let cell = HomePageTVu.dequeueReusableCell(withIdentifier: "PosterTVuCell", for: indexPath) as? PosterTVuCell else {
            return PosterTVuCell()
        }
        return cell
    }
    func loadSectionHeaderTVu(_ indexPath: Int)->UITableViewHeaderFooterView{
        guard let cell = HomePageTVu.dequeueReusableHeaderFooterView(withIdentifier: SectionHeaderTVu.identifier) as? SectionHeaderTVu else {
            return SectionHeaderTVu()
        }
        cell.tag = indexPath
        cell.sectionLabel.text = data[indexPath].sectionName
        return cell
    }
    func loadMediaRowTVuCell(_ indexPath: IndexPath)-> UITableViewCell{
        guard let cell = HomePageTVu.dequeueReusableCell(withIdentifier: "MediaRowTVuCell", for: indexPath) as? MediaRowTVuCell else {
            return MediaRowTVuCell()
        }
        cell.dataForCVu = data[indexPath.section - 2].movieList
        return cell
    }
}
//MARK: - SETUP TABLE VIEW
extension HomeVC{
    func setupTableView(){
        HomePageTVu.delegate = self
        HomePageTVu.dataSource = self
        HomePageTVu.sectionHeaderTopPadding = .zero
    }
    //MARK: - REGISTER CELLS
    func registerTVuCell(){
        
        let headerNib = UINib(nibName: "HeaderTVuCell", bundle: nil)
        HomePageTVu.register(headerNib, forCellReuseIdentifier: "HeaderTVuCell")
        
        let posterNib = UINib(nibName: "PosterTVuCell", bundle: nil)
        HomePageTVu.register(posterNib, forCellReuseIdentifier: "PosterTVuCell")
        
        let nib = UINib(nibName: "MediaRowTVuCell", bundle: nil)
        HomePageTVu.register(nib, forCellReuseIdentifier: "MediaRowTVuCell")
        
        //MARK: - SECTION NIB
        let sectionNib = UINib(nibName: "SectionHeaderTVu", bundle: nil)
        HomePageTVu.register(sectionNib, forHeaderFooterViewReuseIdentifier: SectionHeaderTVu.identifier)
    }
}
