import Foundation
import Combine

@MainActor
class HolidayService: ObservableObject {
    @Published var holidays: [Holiday] = []
    @Published var menuBarTitle: String = "..."

    private var timer: AnyCancellable?

    func fetchHolidays() {
        self.menuBarTitle = "刷新中..."
        
        // 从 UserDefaults 读取用户设置的 URL 模板
        let urlTemplate = UserDefaults.standard.string(forKey: "holidayDataURL") ?? ""
        
        // 将 {year} 占位符替换为实际的当前年份
        let year = Calendar.current.component(.year, from: Date())
        let urlString = urlTemplate.replacingOccurrences(of: "{year}", with: "\(year)")

        guard !urlString.isEmpty, let url = URL(string: urlString) else {
            self.menuBarTitle = "URL无效"
            print("URL 无效，请在设置中检查。当前URL: \(urlString)")
            return
        }
        
        print("正在从 URL 获取数据: \(url)")

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let response = try JSONDecoder().decode(HolidayResponse.self, from: data)
                
                self.holidays = response.days
                    .filter { $0.isOffDay }
                    .sorted { $0.date < $1.date }
                
                self.updateMenuBarTitle()
                self.setupTimer()

            } catch {
                print("从 \(url) 获取或解析数据失败: \(error)")
                self.menuBarTitle = "刷新失败"
            }
        }
    }

    private func updateMenuBarTitle() {
        let now = Date()
        let calendar = Calendar.current

        let nextHoliday = holidays.first { holiday in
            guard let holidayDate = holiday.holidayDate else { return false }
            return calendar.startOfDay(for: holidayDate) >= calendar.startOfDay(for: now)
        }

        if let holiday = nextHoliday, let holidayDate = holiday.holidayDate {
            let daysUntil = calendar.dateComponents([.day], from: calendar.startOfDay(for: now), to: calendar.startOfDay(for: holidayDate)).day ?? 0
            self.menuBarTitle = "\(holiday.name): \(daysUntil)天"
        } else {
            self.menuBarTitle = "暂无下个节日"
        }
    }
    
    private func setupTimer() {
        timer?.cancel()
        timer = Timer.publish(every: 3600, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.updateMenuBarTitle()
            }
    }
}
