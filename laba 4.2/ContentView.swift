import SwiftUI

let imageWidth = 120.0

struct PortfolioView: View {
    @State private var notes = ""
    @State private var showAlert = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                Image("avatar")
                    .resizable()
                    .scaledToFit()
                    .frame(width: imageWidth, height: 120)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.black.opacity(0.3), lineWidth: 4))
                    .shadow(radius: 10)
                    .padding(.top, 10)

                Text("Ілля")
                    .font(.title)
                    .fontWeight(.bold)

                
                HStack(alignment: .top) {

                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Вік: 20 рочків")
                        Text("Навчаюсь у: НЛТУ")
                        Text("Курс: 3 курс ІПЗ")
                    }
                    .font(.headline)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 5)

                   
                    VStack {
                        Image("Happy")
                            .resizable()
                            .scaledToFit()
                    }
                    .frame(width: 65, height: 113)
                    .background(Color.purple)
                    .cornerRadius(12)
                    .shadow(radius: 5)
                }
                .padding(.horizontal)


                VStack(alignment: .leading, spacing: 10) {
                    Text("Особлиість:")
                        .font(.caption)
                        .foregroundColor(.black)

                    TextField("Введіть особливість", text: $notes)
                        .textFieldStyle(.roundedBorder)

                    Button(action: {
                        showAlert = true
                    }) {
                        Text("Зберегти")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(15)
                            .background(Color.white)
                            .cornerRadius(10)
                    }
                    .padding(.top, 100)
                    .alert("Мої дані", isPresented: $showAlert) {
                        Button("OK", role: .cancel) {}
                    } message: {
                        Text("""
                        Ім’я: Ілля
                        Вік: 20 років
                        Навчаюсь у: НЛТУ
                        Курс: 3 курс ІПЗ
                        
                        Особливість: \(notes)
                        """)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 30)

                Spacer()
            }
        }
        .background(
            LinearGradient(
                gradient: Gradient(colors: [Color.pink.opacity(0.5)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        )
    }
}

#Preview {
    PortfolioView()
}
