import Foundation

// The top-level response from the API
struct HolidayResponse: Codable {
    let days: [Holiday]
}

// Represents a single day, which might be a holiday or a workday
struct Holiday: Codable, Identifiable {
    let name: String
    let date: String
    let isOffDay: Bool

    // Computed property to conform to Identifiable, using the date as a unique ID
    var id: String { date }

    // Computed property to get a Date object from the date string
    var holidayDate: Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.date(from: date)
    }
}
