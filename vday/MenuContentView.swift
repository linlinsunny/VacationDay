import SwiftUI

struct MenuContentView: View {
    @ObservedObject var holidayService: HolidayService
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("中国法定节假日")
                .font(.headline)
                .padding([.leading, .top, .trailing])

            // 使用新的 holidayEvents 列表
            if holidayService.holidayEvents.isEmpty {
                Spacer()
                ProgressView().frame(maxWidth: .infinity)
                Spacer()
            } else {
                List(holidayService.holidayEvents) { event in
                    HolidayEventRow(event: event) // 为每个事件显示一个 HolidayEventRow
                }
                .listStyle(.plain)
            }
            
            Divider()

            Button("设置...") { openWindow(id: "settings-window") }
                .frame(maxWidth: .infinity, alignment: .center).padding(.top, 8)
            
            Button("刷新") { holidayService.fetchHolidays() }
                .keyboardShortcut("r", modifiers: .command)
                .frame(maxWidth: .infinity, alignment: .center).padding(.top, 8)

            Button("退出") { NSApplication.shared.terminate(nil) }
                .keyboardShortcut("q", modifiers: .command)
                .frame(maxWidth: .infinity, alignment: .center).padding([.top, .bottom], 8)
        }
        .frame(width: 320, height: 450)
    }
}

// 新增：用于显示单个假日事件的视图
struct HolidayEventRow: View {
    let event: HolidayEvent
    let now = Date()

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(event.name)
                .font(.headline)
                .fontWeight(.bold)
            
            HStack {
                Text(statusString)
                    .font(.subheadline)
                    .foregroundColor(statusColor)
                Spacer()
                Text(event.dateRangeString)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 6)
    }

    // 根据当前日期计算状态字符串
    private var statusString: String {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: now)
        let startOfEvent = calendar.startOfDay(for: event.startDate)
        let endOfEvent = calendar.startOfDay(for: event.endDate)

        if startOfToday > endOfEvent {
            return "已结束"
        } else if startOfToday >= startOfEvent && startOfToday <= endOfEvent {
            return "正在放假中 (共\(event.duration)天)"
        } else {
            let daysUntil = calendar.dateComponents([.day], from: startOfToday, to: startOfEvent).day ?? 0
            if daysUntil == 0 {
                return "就是今天！(共\(event.duration)天)"
            } else {
                return "还有\(daysUntil)天 (共\(event.duration)天)"
            }
        }
    }
    
    // 根据状态返回不同颜色
    private var statusColor: Color {
        let calendar = Calendar.current
        if calendar.startOfDay(for: now) > calendar.startOfDay(for: event.endDate) {
            return .secondary
        }
        return .accentColor
    }
}
