import UIKit

final class KeyboardView: UIView {

    var onInsert: ((String) -> Void)?

    private let titleLabel = UILabel()
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
        showCategories()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup() {
        backgroundColor = UIColor(red: 0.07, green: 0.06, blue: 0.07, alpha: 1)

        titleLabel.text = "VERBA ADMIN"
        titleLabel.textColor = .white
        titleLabel.font = .boldSystemFont(ofSize: 19)

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = 8
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        let header = UIStackView(arrangedSubviews: [titleLabel])
        header.axis = .horizontal
        header.alignment = .center

        addSubview(header)
        addSubview(scrollView)
        scrollView.addSubview(contentStack)

        header.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: topAnchor, constant: 10),
            header.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            header.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            header.heightAnchor.constraint(equalToConstant: 30),

            scrollView.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 8),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func clearMenu() {
        contentStack.arrangedSubviews.forEach {
            contentStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
    }

    private func addButton(_ title: String, action: @escaping () -> Void) {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        button.backgroundColor = UIColor(red: 0.35, green: 0.07, blue: 0.10, alpha: 1)
        button.layer.cornerRadius = 9
        button.contentHorizontalAlignment = .left
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 12, bottom: 10, right: 12)
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 42).isActive = true

        button.addAction(UIAction { _ in action() }, for: .touchUpInside)
        contentStack.addArrangedSubview(button)
    }

    private func addBackButton() {
        addButton("← НАЗАД") { [weak self] in
            self?.showCategories()
        }
    }

    private func showCategories() {
        clearMenu()

        addButton("📨 ЗВЕРНЕННЯ") { [weak self] in
            self?.showReplies(category: "ЗВЕРНЕННЯ")
        }

        addButton("🛟 ДОПОМОГА") { [weak self] in
            self?.showReplies(category: "ДОПОМОГА")
        }

        addButton("📋 ПРАВИЛА") { [weak self] in
            self?.showRules()
        }

        addButton("⚖️ ПОКАРАННЯ") { [weak self] in
            self?.showPunishments()
        }

        addButton("🎓 НАВЧАННЯ") { [weak self] in
            self?.showQuiz()
        }
    }

    private func showReplies(category: String) {
        clearMenu()
        addBackButton()

        for reply in BinderData.replies where reply.category == category {
            addButton(reply.title) { [weak self] in
                self?.onInsert?(reply.text)
            }
        }
    }

    private func showRules() {
        clearMenu()
        addBackButton()

        for rule in BinderData.rules {
            addButton("\(rule.name) — \(rule.description)") {}
        }
    }

    private func showPunishments() {
        clearMenu()
        addBackButton()

        for punishment in BinderData.punishments {
            addButton(punishment) {}
        }
    }

    private func showQuiz() {
        clearMenu()
        addBackButton()

        for item in BinderData.quiz {
            addButton(item.question) {}
            for option in item.options {
                addButton("• \(option)") {}
            }
        }
    }
}
