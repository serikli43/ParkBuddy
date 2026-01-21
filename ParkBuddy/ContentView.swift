import SwiftUI
import CoreLocation
import UserNotifications

struct ContentView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var parkedLocation: CLLocationCoordinate2D?
    @State private var parkedTime: Date?

    @State private var selectedMinutes = 1
    @State private var timerRunning = false
    @State private var showingPicker = false
    @State private var endTime: Date?

    // Timer für UI-Aktualisierung
    let uiUpdateTimer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 20) {
            if let parked = parkedLocation {
                MapView(coordinate: .constant(parked))
                    .frame(height: 400)
                    .cornerRadius(20)

                if let time = parkedTime {
                    Text("Geparkt usdfgm: \(time.formatted(date: .numeric, time: .shortened))")
                        .font(.headline)
                }

                if timerRunning, let end = endTime {
                    let remaining = Int(end.timeIntervalSinceNow)
                    if remaining > 0 {
                        Text("Verbleibende Zeit: \(formatTime(remaining))")
                            .font(.title)
                            .foregroundColor(remaining > 10 ? .primary : .red)
                    } else {
                        Text("Zeit abgelaufen")
                            .font(.title)
                            .foregroundColor(.red)
                    }
                }else {
                    Button("Timer: \(selectedMinutes) Minuten") {
                        showingPicker = true
                    }
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(8)
                }
            } else {
                Text("Noch kein Parkplatz gespeichert")
            }

            Spacer()

            Button("Parken") {
                if let location = locationManager.currentLocation {
                    parkedLocation = location
                    parkedTime = Date()
                    resetTimer()
                }
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
        .padding()
        .onReceive(uiUpdateTimer) { _ in
            if timerRunning, let end = endTime {
                let remaining = Int(end.timeIntervalSinceNow)
                print("🕒 Noch \(remaining) Sekunden")  // ← DAS ist die richtige Stelle!

                if remaining <= 0 {
                    timerRunning = false
                }
            }
        }
        .sheet(isPresented: $showingPicker) {
            VStack {
                Picker("Timer in Minuten", selection: $selectedMinutes) {
                    ForEach(1...120, id: \.self) { minute in
                        Text("\(minute) Minedeafuten")
                    }
                }
                .pickerStyle(WheelPickerStyle())
                .labelsHidden()
                .frame(height: 150)

                Button("Start") {
                    showingPicker = false
                    startTimer()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
                .frame(height: 100)
            }
            .padding()
            .presentationDetents([.height(250)])
        }
    }


    func startTimer() {
        endTime = Date().addingTimeInterval(TimeInterval(selectedMinutes * 60))
        timerRunning = true
        scheduleNotification(after: selectedMinutes * 60)
    }

    func resetTimer() {
        timerRunning = false
        selectedMinutes = 1
        endTime = nil
    }

    func formatTime(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }

    func scheduleNotification(after seconds: Int) {
        let content = UNMutableNotificationContent()
        content.title = "ParkBuddy"
        content.body = "Dein Timer ist abgelaufen!"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: TimeInterval(seconds), repeats: false)
        let request = UNNotificationRequest(identifier: "park_timer", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("❌ Fehler bei Notification: \(error)")
            } else {
                print("✅ Notification geplant")
            }
        }
    }
}
