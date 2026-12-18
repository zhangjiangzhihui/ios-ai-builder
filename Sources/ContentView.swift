import SwiftUI

struct ContentView: View {
    @State private var tapCount = 0

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    }

    private var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "hammer.circle.fill")
                    .font(.system(size: 72))
                    .foregroundStyle(.blue.gradient)

                VStack(spacing: 8) {
                    Text("iOS AI Builder")
                        .font(.largeTitle.bold())

                    Text("云端自动构建流水线已打通")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 10) {
                    HStack {
                        Text("版本")
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("v\(appVersion) (Build \(buildNumber))")
                            .fontWeight(.medium)
                    }
                    Divider()
                    HStack {
                        Text("交互测试计数")
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("\(tapCount)")
                            .fontWeight(.semibold)
                            .monospacedDigit()
                    }
                }
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button {
                    tapCount += 1
                } label: {
                    Label("点我测试运行状态", systemImage: "hand.tap.fill")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Spacer()
            }
            .padding(24)
            .navigationTitle("首页")
        }
    }
}
