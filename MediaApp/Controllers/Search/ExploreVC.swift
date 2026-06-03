/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/

class ExploreVC: UIViewController{
    //MARK: - OUTLETS
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet var searchBar: UISearchBar!
    
    //MARK: - VARIABLES
    var imageData = ["Spiderman 3", "Spiderman 3", "Spiderman 3","Spiderman 3", "Spiderman 2", "Home Alone","Home Alone", "Seven", "Hangover", "Hangover", "Hangover", "Hangover", "Spiderman 3", "Spiderman 3", "Spiderman 3","Spiderman 3", "Spiderman 2", "Home Alone","Home Alone", "Seven", "Hangover", "Hangover", "Hangover", "Hangover"]
    var filteredData: [String] = []
    
    //MARK: - VIEW CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        registerCollectionNibs()
        setupTableView()
        registerNibs()
        setupSearchBar()
    }
    //MARK: - LAYPUT SUBVIEWS
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        layoutSearchBar()
    }
    //MARK: - ACTION
    @IBAction func backButtonTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}
