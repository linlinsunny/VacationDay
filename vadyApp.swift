import SwiftUI

@main
struct vadyApp: App {
    @StateObject private var holidayService = HolidayService()

    init() {
        // 为应用注册一个默认的 URL。如果用户没有设置过，则使用此值。
        UserDefaults.standard.register(defaults: [
            "holidayDataURL": "https://gitee.com/holiday-cn/holiday-cn/raw/master/data/{year}.json"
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

        // 添加标准的设置窗口场景
        Settings {
            SettingsView()
        }
    }
}
