//
//  PostsViewController.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import UIKit
import RxSwift
import RxCocoa
import RealmSwift

class PostsViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    
    let viewModel: PostsViewModel
    private let disposeBag = DisposeBag()
    
    //MARK: - Initializer
    init(viewModel: PostsViewModel) {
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
        self.viewModel = PostsViewModel(repository: repository)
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
        viewModel.populateData.accept(()) // Refresh list
    }
    
    //MARK: - setupUI
    private func setupUI() {
        view.backgroundColor = .systemGroupedBackground
        
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
    }
    
    //MARK: - reigsterTableCell
    private func reigsterTableCell() {
        let nib = UINib(nibName: "PostCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "PostCell")
    }
    
    //MARK: - setupBindings
    // bind UI input/output streams with vm
    private func setupBindings() {
        viewModel.responsePosts
            .bind(to: tableView.rx.items(cellIdentifier: "PostCell", cellType: PostCell.self)) {count, post, cell in
                cell.configure(with: post)
            }
            .disposed(by: disposeBag)
        
        tableView.rx.modelSelected(Post.self)
            .subscribe(onNext: { [weak self] post in
                self?.viewModel.favoriteSelected.accept(post)
            })
            .disposed(by: disposeBag)
        
        viewModel.error
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] message in
                self?.showAlertController(message: message)
            })
            .disposed(by: disposeBag)
    }
    
    //MARK: - showAlertController
    // Errors from the view model
    private func showAlertController(message: String) {
        let alert = UIAlertController(title: "Errorr", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    //MARK: - Action: logoutTapped
    @IBAction func logoutTapped(_ sender: UIBarButtonItem) {
        SessionManager().clearSession() // Cleared saved session
        
        // Switch user back to login
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController else {
            return
        }
        tabBarController?.navigationController?.setViewControllers([loginVC], animated: true)
    }
}
