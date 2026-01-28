import SwiftUI

@main
struct vadyApp: App {
    @StateObject private var holidayService = HolidayService()

    init() {
        UserDefaults.standard.register(defaults: [
            "holidayDataURL": "https://cdn.jsdelivr.net/gh/NateScarlet/holiday-cn@master/{year}.json"
        ])
    }

    var body: some Scene {
        MenuBarExtra {
            MenuContentView(holidayService: holidayService)
        } label: {
            Text(holidayService.menuBarTitle)
                .onAppear {
                    holidayService.fetchHolidays()
                }
        }
        .menuBarExtraStyle(.window)

        // 将设置定义为一个可手动打开的窗口，而不是应用主菜单项
        Window("应用设置", id: "settings-window") {
            SettingsView()
        }
        .windowResizability(.contentSize) // 设置窗口大小为内容大小，且不可调整
    }
}