import SwiftUI

struct SettingsView: View {
    // @AppStorage 会将这个变量与本地存储自动双向绑定
    @AppStorage("holidayDataURL") private var holidayDataURL: String = ""

    var body: some View {
        Form {
            VStack(alignment: .leading, spacing: 8) {
                Text("节假日数据源 URL")
                    .font(.headline)
                
                TextField("URL", text: $holidayDataURL)
                    .textFieldStyle(.roundedBorder)
                
                Text("说明：请提供一个包含 `{year}` 占位符的 JSON 数据链接。应用在请求时会自动将 `{year}` 替换为当前年份。")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .frame(width: 480, height: 120)
    }
}
