//
//  LoginViewController.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/28/26.
//

import UIKit
import RxCocoa
import RxSwift

class LoginViewController: UIViewController {

    var onLoginSuccessfully: (()->Void)?
    // UI Components
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var submitButton: UIButton!
    @IBOutlet weak var containerView: UIView!
    
    var viewModel: LoginViewModel
    private let disposeBag = DisposeBag()

    //MARK: - Initializer
    init(viewModel: LoginViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    //MARK: - Required init()
    // Build default dependencies when opened from storyboard
    required init?(coder: NSCoder) {
        self.viewModel = LoginViewModel(sessionManager: SessionManager())
        super.init(coder: coder)
    }
    
    // MARK: - viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupInitialUIState()
        setupBindings()
    }

    // MARK: - setupUI()
    private func setupUI() {
        // TextField
        emailTextField.layer.cornerRadius = AppConstants.UIComponents.cornerRadius
        passwordTextField.layer.cornerRadius = AppConstants.UIComponents.cornerRadius
        
        // Custom padding on leading side
        let leftPadding: CGFloat = 12
        emailTextField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: leftPadding, height: 1))
        emailTextField.leftViewMode = .always
        passwordTextField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: leftPadding, height: 1))
        passwordTextField.leftViewMode = .always

        //Submit Button
        submitButton.layer.cornerRadius = AppConstants.UIComponents.cornerRadius
        submitButton.setTitleColor(.white, for: .normal)
        submitButton.setTitleColor(.white, for: .disabled)
        submitButton.backgroundColor = .systemBlue
        submitButton.setAttributedTitle(
            NSAttributedString(
                string: "Submit",
                attributes: [.foregroundColor: UIColor.white]
            ),
            for: .disabled
        ) // For keeping the white colour, try disablin to see the difference
        submitButton.configurationUpdateHandler = { button in
            button.configuration?.baseBackgroundColor = .systemBlue
            button.configuration?.baseForegroundColor = .white
            button.tintColor = .white
        }

        // Parent/Container View
        containerView.layer.cornerRadius = AppConstants.UIComponents.cornerRadius
        
        containerView.backgroundColor = .secondarySystemBackground
        containerView.layer.cornerRadius = 18
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.08
        containerView.layer.shadowRadius = 12
        containerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        
    }
    // MARK: - setupUIState()
    // default/on load UI state
    private func setupInitialUIState() {
        passwordTextField.isSecureTextEntry = true

        submitButton.isEnabled = false
        submitButton.alpha = 0.5
    }
    
    // MARK: - setupBindings()
    // bind UI input/output streams with vm
    private func setupBindings() {
        emailTextField.rx.text.orEmpty
            .bind(to: viewModel.emailInput)
            .disposed(by: disposeBag)
        
        passwordTextField.rx.text.orEmpty
            .bind(to: viewModel.passwordInput)
            .disposed(by: disposeBag)
        
        submitButton.rx.tap
            .bind(to: viewModel.submitButtomTapped)
            .disposed(by: disposeBag)
        
        viewModel.isSubmitButtonEnabled
            .bind(to: submitButton.rx.isEnabled)
            .disposed(by: disposeBag)

        viewModel.isSubmitButtonEnabled
            .map { $0 ? 1.0 : 0.5 }
            .bind(to: submitButton.rx.alpha)
            .disposed(by: disposeBag)
        
        viewModel.loginSucceeded
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] in
                if let onLoginSuccessfully = self?.onLoginSuccessfully {
                    onLoginSuccessfully()
                    return
                }
                
                // Fallback for storyboard-based launch when coordinator callback is not injected.
                let storyboard = UIStoryboard(name: "Main", bundle: nil)
                guard let homeTabBarController = storyboard.instantiateViewController(withIdentifier: "HomeTabBarController") as? HomeTabBarController else {
                    return
                }
                self?.navigationController?.setViewControllers([homeTabBarController], animated: true)
            })
            .disposed(by: disposeBag)

    }


}

