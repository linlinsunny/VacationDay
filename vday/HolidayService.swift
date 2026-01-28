import Foundation
import Combine

@MainActor
class HolidayService: ObservableObject {
    @Published var holidays: [Holiday] = []
    @Published var holidayEvents: [HolidayEvent] = [] // 新增：用于存储假日事件
    @Published var menuBarTitle: String = "..."

    private var timer: AnyCancellable?

    func fetchHolidays() {
        self.menuBarTitle = "刷新中..."
        let urlTemplate = UserDefaults.standard.string(forKey: "holidayDataURL") ?? ""
        let year = Calendar.current.component(.year, from: Date())
        let urlString = urlTemplate.replacingOccurrences(of: "{year}", with: "\(year)")

        guard !urlString.isEmpty, let url = URL(string: urlString) else {
            self.menuBarTitle = "URL无效"
            return
        }

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let response = try JSONDecoder().decode(HolidayResponse.self, from: data)
                
                self.holidays = response.days
                    .filter { $0.isOffDay }
                    .sorted { $0.date < $1.date }
                
                self.groupHolidaysIntoEvents() // 新增：调用方法来组合假期
                self.updateMenuBarTitle()
                self.setupTimer()

            } catch {
                print("获取或解析数据失败: \(error)")
                self.menuBarTitle = "刷新失败"
            }
        }
    }

    // 新增：将分散的假日合并为连续的假日事件
    private func groupHolidaysIntoEvents() {
        guard !holidays.isEmpty else { return }

        var allEvents: [HolidayEvent] = []
        var i = 0
        while i < holidays.count {
            let currentHoliday = holidays[i]
            var j = i
            
            // 查找当前假日事件的结束点
            while j + 1 < holidays.count &&
                  holidays[j+1].name == currentHoliday.name &&
                  isConsecutive(day: holidays[j].holidayDate, and: holidays[j+1].holidayDate) {
                j += 1
            }
            
            let firstDay = holidays[i]
            let lastDay = holidays[j]
            let duration = (j - i) + 1
            
            if let startDate = firstDay.holidayDate, let endDate = lastDay.holidayDate {
                let event = HolidayEvent(name: firstDay.name, startDate: startDate, endDate: endDate, duration: duration)
                allEvents.append(event)
            }
            
            i = j + 1
        }
        self.holidayEvents = allEvents
    }

    // 新增：辅助函数，检查两个日期是否连续
    private func isConsecutive(day date1: Date?, and date2: Date?) -> Bool {
        guard let date1 = date1, let date2 = date2 else { return false }
        return Calendar.current.isDate(date2, inSameDayAs: Calendar.current.date(byAdding: .day, value: 1, to: date1)!)
    }

    private func updateMenuBarTitle() {
        // ... 此函数内容保持不变 ...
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
        // ... 此函数内容保持不变 ...
        timer?.cancel()
        timer = Timer.publish(every: 3600, on: .main, in: .common).autoconnect().sink { [weak self] _ in self?.updateMenuBarTitle() }
    }
}