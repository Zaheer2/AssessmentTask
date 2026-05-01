//
//  FavoritesViewController.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import UIKit
import RxSwift
import RxCocoa
import RealmSwift

class FavoritesViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!

    private let viewModel: FavoritesViewModel
    private let disposeBag = DisposeBag()
    private let favoritesRelay = BehaviorRelay<[Post]>(value: [])

    //MARK: - Initializer
    init(viewModel: FavoritesViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    //MARK: - Required init()
    // Build required dependencies when opened from storyboard
    required init?(coder: NSCoder) {
        let realmManager = RealmManager(configuration: .defaultConfiguration)
        let repository = PostRepository(
            remoteDataSoruce: PostOnlineDataSource(networkManager: NetworkManager()),
            offlineDataSource: PostOfflineDataSource(realmManager: realmManager)
        )
        self.viewModel = FavoritesViewModel(repository: repository)
        super.init(coder: coder)
    }

    //MARK: - viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        reigsterTableCell()
        setupBindings()
        viewModel.populateData.accept(())
    }
    
    //MARK: - viewWillAppear
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.populateData.accept(()) // Refresh favorites list
    }
    
    //MARK: - setupUI
    private func setupUI() {
        view.backgroundColor = .systemGroupedBackground
        
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
    }
    
    //MARK: - reigsterTableCell
    private func reigsterTableCell() {
        let nib = UINib(nibName: "FavoriteCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "FavoriteCell")
    }

    //MARK: - setupBindings
    // bind UI input/output streams with vm
    private func setupBindings() {
        viewModel.favoritesPosts
            .observe(on: MainScheduler.instance)
            .do(onNext: { [weak self] posts in
                self?.favoritesRelay.accept(posts)
            })
            .bind(to: tableView.rx.items(cellIdentifier: "FavoriteCell", cellType: FavoriteCell.self)) { count, post, cell in
                cell.configure(with: post)
            }
            .disposed(by: disposeBag)

        tableView.rx.itemDeleted
            .withLatestFrom(favoritesRelay.asObservable()) { indexPath, posts in
                guard indexPath.row < posts.count else { return nil }
                return posts[indexPath.row]
            }
            .compactMap { $0 }
            .bind(to: viewModel.unfavoritePost)
            .disposed(by: disposeBag)
    }

    //MARK: - Action: logoutTapped
    @IBAction func logoutTapped(_ sender: UIBarButtonItem) {
        SessionManager().clearSession() // Clear saved session
        
        // navigate user back to login
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController else {
            return
        }
        tabBarController?.navigationController?.setViewControllers([loginVC], animated: true)
    }
}
