import SwiftUI

struct MenuContentView: View {
    // ObservedObject connects the view to the service
    @ObservedObject var holidayService: HolidayService
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("中国法定节假日")
                .font(.headline)
                .padding()

            // Show a loading indicator while holidays are being fetched
            if holidayService.holidays.isEmpty {
                Spacer()
                ProgressView()
                    .frame(maxWidth: .infinity)
                Spacer()
            } else {
                // Once data is loaded, display the list of holidays
                List(holidayService.holidays) { holiday in
                    HStack {
                        Text(holiday.name)
                        Spacer()
                        Text(holiday.date)
                            .foregroundColor(.secondary)
                    }
                }
                .listStyle(.plain)
            }
            
            Divider()
            
            // Refresh Button
            Button("刷新") {
                holidayService.fetchHolidays()
            }
            .keyboardShortcut("r", modifiers: .command)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.top, 8)

            // Quit Button
            Button("退出") {
                NSApplication.shared.terminate(nil)
            }
            .keyboardShortcut("q", modifiers: .command)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.bottom, 8)
        }
        .frame(width: 320, height: 450) // Define the size of the dropdown window
    }
}
