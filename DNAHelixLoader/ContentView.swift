import SwiftUI

struct ContentView: View {
    var body: some View {
        Wave3DView()
    }
}

#Preview {
    ContentView()
}

struct Wave3DView: View {
    
    @State private var animate = false
    
    var body: some View {
        ZStack {
            
            Color.black.ignoresSafeArea()
            
            ZStack {
                
                ForEach(0..<6) { i in
                    
                    Circle()
                        .stroke(
                            LinearGradient(
                                colors: [.cyan, .blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            ),
                            lineWidth: 2
                        )
                        .frame(width: 100 + CGFloat(i * 40))
                        .rotation3DEffect(
                            .degrees(animate ? 360 : 0),
                            axis: (x: 1, y: 1, z: 0)
                        )
                        .opacity(0.2 + Double(i) * 0.15)
                        .animation(
                            .linear(duration: Double(4 + i))
                                .repeatForever(autoreverses: false),
                            value: animate
                        )
                }
                
                // Center glow
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [.blue.opacity(0.8), .clear],
                            center: .center,
                            startRadius: 10,
                            endRadius: 80
                        )
                    )
                    .frame(width: 120, height: 120)
                    .blur(radius: 20)
            }
        }
        .onAppear {
            animate = true
        }
    }
}

#Preview {
    Wave3DView()
}
