/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class HomeVC: UIViewController {
//MARK: - OUTLETS
    @IBOutlet weak var HomePageTVu: UITableView!
    @IBOutlet weak var customNavbar: Navbar!
    //MARK: - VARIABLES
    var data: [SectionData]!
    //MARK: - VIEW CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        registerTVuCell()
        loadData()
        searchBarUsed()
        // Do any additional setup after loading the view.
    }
}
//MARK: - SEARCH BAR FUNCTIONS
extension HomeVC{
    func searchBarUsed(){
        customNavbar.searchTapped = { [weak self] in
            guard let self = self else { return }
            let storyboard = UIStoryboard(name: "Explore", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "ExploreVC")
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}
