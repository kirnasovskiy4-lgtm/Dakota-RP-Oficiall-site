import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color(red: 0.07, green: 0.05, blue: 0.06)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("VERBA ADMIN")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Твій адміністративний помічник")
                    .foregroundColor(.gray)

                Image(systemName: "keyboard")
                    .font(.system(size: 65))
                    .foregroundColor(.red)

                Text("Швидкі відповіді • Правила • Навчання")
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                Text("Щоб увімкнути клавіатуру, відкрий Налаштування → Основні → Клавіатура.")
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding()
            }
            .padding()
        }
    }
}
