import UIKit

final class KeyboardView: UIView {

    var onInsert: ((String) -> Void)?

    private let replies: [(String, String)] = [
        ("Прийняття", "Вітаю, шановний гравцю! Працюю над вашим зверненням. Приємної гри!"),
        ("Подробиці", "Вітаю, шановний гравцю! Опишіть суть вашого звернення детальніше. Приємної гри!"),
        ("Очікуйте", "Ваше звернення прийняте. Будь ласка, зачекайте, поки адміністрація його опрацює."),
        ("Немає доказів", "Для розгляду вашого звернення потрібні докази ситуації. Будь ласка, надайте відповідні матеріали."),
        ("Допомога", "Опишіть, будь ласка, вашу технічну проблему детальніше. Спробуємо допомогти."),
        ("Завершення", "Якщо у вас більше немає запитань, я завершу діалог. Гарної гри!")
    ]

    init() {
        super.init(frame: .zero)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        backgroundColor = UIColor(red: 0.08, green: 0.06, blue: 0.07, alpha: 1)

        let title = UILabel()
        title.text = "VERBA ADMIN"
        title.textColor = .white
        title.font = .boldSystemFont(ofSize: 17)
        title.textAlignment = .center

        let subtitle = UILabel()
        subtitle.text = "ШВИДКІ ВІДПОВІДІ"
        subtitle.textColor = UIColor(red: 0.9, green: 0.25, blue: 0.25, alpha: 1)
        subtitle.font = .boldSystemFont(ofSize: 10)
        subtitle.textAlignment = .center

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 7
        stack.translatesAutoresizingMaskIntoConstraints = false

        for (name, message) in replies {
            let button = UIButton(type: .system)
            button.setTitle(name, for: .normal)
            button.setTitleColor(.white, for: .normal)
            button.backgroundColor = UIColor(red: 0.22, green: 0.08, blue: 0.09, alpha: 1)
            button.layer.cornerRadius = 9
            button.heightAnchor.constraint(equalToConstant: 36).isActive = true

            button.addAction(UIAction { [weak self] _ in
                self?.onInsert?(message)
            }, for: .touchUpInside)

            stack.addArrangedSubview(button)
        }

        let header = UIStackView(arrangedSubviews: [title, subtitle])
        header.axis = .vertical
        header.spacing = 3

        let main = UIStackView(arrangedSubviews: [header, stack])
        main.axis = .vertical
        main.spacing = 12
        main.translatesAutoresizingMaskIntoConstraints = false

        addSubview(main)

        NSLayoutConstraint.activate([
            main.topAnchor.constraint(equalTo: topAnchor, constant: 10),
            main.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            main.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            main.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -10)
        ])
    }
}
