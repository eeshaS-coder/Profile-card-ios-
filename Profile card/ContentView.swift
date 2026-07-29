import SwiftUI

// MARK: - Confetti Piece Model
struct ConfettiPiece: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var emoji: String
    var rotation: Double
    var scale: CGFloat
}

struct ContentView: View {

    // MARK: - Data
    let name = "Eesha Saxena"
    let college = "NMIMS"
    let skills = ["🐍 Python", "🤖 C", "🐙 GitHub"]
    let bio = "future AI engineer 🚀 building things to learn, one project at a time"
    let confettiEmojis = ["✨", "🎉","🎁", "💫", "🌟", "🎊"]

    // MARK: - State
    @State private var isHi = false
    @State private var isPressed = false
    @State private var confetti: [ConfettiPiece] = []

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 0.42, green: 0.29, blue: 0.95),
                    Color(red: 0.29, green: 0.63, blue: 0.95),
                    Color(red: 0.95, green: 0.42, blue: 0.75)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // MARK: - Card
            VStack(spacing: 18) {

                // Profile picture with glowing ring
                ZStack {
                    Circle()
                        .stroke(
                            LinearGradient(
                                           colors: [.black, .black.opacity(0.5)],
                                           startPoint: .topLeading,
                                           endPoint: .bottomTrailing
                                       ),
                                       lineWidth: 4
                                   )
                                   .frame(width: 138, height: 138)

                               Image("profile")
                                   .resizable()
                                   .scaledToFill()
                                   .frame(width: 140, height: 200)
                                   .clipShape(Circle())
                                   .shadow(color: .black.opacity(0.2), radius: 10, y: 5)
                           }
                           .padding(.top, 10)

                // Name
                Text(name)
                    .font(.system(size: 32, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)

                // College
                Text(college)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)

                // Skills
                HStack(spacing: 8) {
                    ForEach(skills, id: \.self) { skill in
                        Text(skill)
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(.ultraThinMaterial)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
                .padding(.top, 4)

                // Bio
                Text(bio)
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 26)
                    .padding(.top, 4)

          

                // Button — triggers confetti
                Button {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.5)) {
                        isHi.toggle()
                    }
                    burstConfetti()
                } label: {
                    Text(isHi ? "hii 👋✨" : "Click for a suprise")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(Color(red: 0.42, green: 0.29, blue: 0.95))
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
                        .scaleEffect(isPressed ? 0.95 : 1.0)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 30)
                .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity) { } onPressingChanged: { pressing in
                    withAnimation(.easeInOut(duration: 0.15)) {
                        isPressed = pressing
                    }
                }
                .padding(.bottom, 30)
            }
            .frame(maxWidth: 340)
            .background(.ultraThinMaterial.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 32, style: .continuous)
                    .stroke(Color.white.opacity(0.25), lineWidth: 1)
            )
            .padding(24)
            .shadow(color: .black.opacity(0.25), radius: 20, y: 10)

            // MARK: - Confetti Layer
            GeometryReader { geo in
                ForEach(confetti) { piece in
                    Text(piece.emoji)
                        .font(.system(size: 22))
                        .scaleEffect(piece.scale)
                        .rotationEffect(.degrees(piece.rotation))
                        .position(x: piece.x, y: piece.y)
                }
            }
            .allowsHitTesting(false)
        }
    }

    // MARK: - Confetti Logic
    func burstConfetti() {
        let screenWidth = UIScreen.main.bounds.width
        let buttonY = UIScreen.main.bounds.height * 0.75 // roughly where the button sits

        var newPieces: [ConfettiPiece] = []
        for _ in 0..<24 {
            let piece = ConfettiPiece(
                x: screenWidth / 2,
                y: buttonY,
                emoji: confettiEmojis.randomElement() ?? "✨",
                rotation: Double.random(in: 0...360),
                scale: CGFloat.random(in: 0.7...1.3)
            )
            newPieces.append(piece)
        }
        confetti = newPieces

        // Animate each piece flying outward and fading
        for index in confetti.indices {
            let randomX = CGFloat.random(in: -280...280)
            let randomY = CGFloat.random(in: -600 ... -200)
            withAnimation(.easeOut(duration: 4)) {
                confetti[index].x += randomX
                confetti[index].y += randomY
                confetti[index].scale = 4
            }
        }

        // Clean up after animation finishes
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            confetti.removeAll()
        }
    }
}

#Preview {
    ContentView()
}
