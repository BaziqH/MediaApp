//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//
    
//MARK: - TABLE VIEW
extension ExploreVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        loadSearchRowTVuCell(indexPath)
    }
}
//MARK: - LOAD CELLS
extension ExploreVC{
    func loadSearchRowTVuCell(_ indexPath: IndexPath)->UITableViewCell{
        let cell = tableView.dequeueReusableCell(withIdentifier: "SearchRowTVuCell", for: indexPath) as! SearchRowTVuCell
        cell.configure(withimage: filteredData[indexPath.row], andlabel: filteredData[indexPath.row])
        return cell
    }
}
//MARK: - SETUP CELLS
extension ExploreVC{
    func setupTableView(){
        tableView.delegate = self
        tableView.dataSource = self
    }
    func registerNibs(){
        let nibTable = UINib(nibName: "SearchRowTVuCell", bundle: nil)
        tableView.register(nibTable, forCellReuseIdentifier: "SearchRowTVuCell")
    }
}
