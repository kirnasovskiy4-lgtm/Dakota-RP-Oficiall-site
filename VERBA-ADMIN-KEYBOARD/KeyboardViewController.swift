import UIKit

class KeyboardViewController: UIInputViewController {

    private let titleLabel = UILabel()
    private let menuButton = UIButton(type: .system)
    private let replyButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboard()
    }

    private func setupKeyboard() {
        view.backgroundColor = UIColor(red: 0.07, green: 0.06, blue: 0.07, alpha: 1)

        titleLabel.text = "VERBA ADMIN"
        titleLabel.textColor = .white
        titleLabel.font = .boldSystemFont(ofSize: 20)
        titleLabel.textAlignment = .center

        menuButton.setTitle("V  ВІДКРИТИ БІНДЕР", for: .normal)
        menuButton.backgroundColor = UIColor(red: 0.65, green: 0.08, blue: 0.12, alpha: 1)
        menuButton.setTitleColor(.white, for: .normal)
        menuButton.layer.cornerRadius = 12
        menuButton.addTarget(self, action: #selector(showReplies), for: .touchUpInside)

        replyButton.setTitle("Вітаю! Чим можу допомогти?", for: .normal)
        replyButton.backgroundColor = UIColor.darkGray
        replyButton.setTitleColor(.white, for: .normal)
        replyButton.layer.cornerRadius = 10
        replyButton.addTarget(self, action: #selector(insertReply), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            menuButton,
            replyButton
        ])

        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -12),
            menuButton.heightAnchor.constraint(equalToConstant: 48),
            replyButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    @objc private func showReplies() {
        let alert = UIAlertController(
            title: "VERBA ADMIN",
            message: "Біндер буде розширено наступними категоріями.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Добре", style: .default))
        present(alert, animated: true)
    }

    @objc private func insertReply() {
        textDocumentProxy.insertText("Вітаю! Чим можу допомогти?")
    }
}
