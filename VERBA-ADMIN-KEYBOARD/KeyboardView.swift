import UIKit

class KeyboardViewController: UIInputViewController {

    private var keyboardMenu: KeyboardView!

    override func viewDidLoad() {
        super.viewDidLoad()

        keyboardMenu = KeyboardView()
        keyboardMenu.translatesAutoresizingMaskIntoConstraints = false

        keyboardMenu.onInsert = { [weak self] text in
            self?.textDocumentProxy.insertText(text)
        }

        view.addSubview(keyboardMenu)

        NSLayoutConstraint.activate([
            keyboardMenu.topAnchor.constraint(equalTo: view.topAnchor),
            keyboardMenu.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            keyboardMenu.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            keyboardMenu.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        requestSupplementaryLexicon { _ in }
    }

    override func textWillChange(_ textInput: UITextInput?) {}

    override func textDidChange(_ textInput: UITextInput?) {}
}
