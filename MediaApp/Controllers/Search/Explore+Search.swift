//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//
    
//MARK: - SEARCH
extension ExploreVC: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let isEmpty = searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty

            if isEmpty {
                filteredData.removeAll()
                tableView.isHidden = true
                collectionView.isHidden = false
            } else {
                filteredData = imageData.filter {
                    $0.localizedCaseInsensitiveContains(searchText)
                }
                tableView.isHidden = false
                collectionView.isHidden = true
            }
            tableView.reloadData()
        }
    
        func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
            searchBar.text = ""
            searchBar.resignFirstResponder()
            filteredData.removeAll()
            tableView.isHidden = true
            collectionView.isHidden = false
            tableView.reloadData()
        }
}
//MARK: - SETUP SEARCH BAR DELEGATE
extension ExploreVC{
    func setupSearchBar(){
        searchBar.delegate = self
    }
    func layoutSearchBar(){
        let textField = searchBar.searchTextField
        textField.layer.cornerRadius = 20
        textField.clipsToBounds = true
    }
}
