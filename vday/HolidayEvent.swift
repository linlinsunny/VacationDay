import Foundation

struct HolidayEvent: Identifiable {
    let id = UUID()
    let name: String
    let startDate: Date
    let endDate: Date
    let duration: Int
    
    // 一个计算属性，用于生成日期的可读描述，例如 "2月17日 - 2月23日"
    var dateRangeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "M月d日"
        if duration == 1 {
            return formatter.string(from: startDate)
        } else {
            return "\(formatter.string(from: startDate)) - \(formatter.string(from: endDate))"
        }
    }
}
