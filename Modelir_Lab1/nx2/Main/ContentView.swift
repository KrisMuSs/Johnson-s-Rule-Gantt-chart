

import SwiftUI


// Главный View
struct ContentView: View {
    let baseJobs: [Job] = [
        Job(id: 1, a: 10, b: 5),
        Job(id: 2, a: 7,  b: 4),
        Job(id: 3, a: 3,  b: 6),
        Job(id: 4, a: 5,  b: 7),
        Job(id: 5, a: 2,  b: 9)
    ]
    
    @State private var selectedMode = 0
    
    private let squareSize = CGSize(width: 18, height: 18)
    private let spacingBetween: CGFloat = 2
    
    var displayedSequence: [Job] {
        let scheduler = JohnsonScheduler(jobs: baseJobs)
        switch selectedMode {
        case 0:
            return scheduler.originalOrder
        case 1:
            return scheduler.johnsonOrder
        case 2:
            return scheduler.permutationOrder
        default:
            return scheduler.originalOrder
        }
    }
    
    var body: some View {
        let scheduler = JohnsonScheduler(jobs: baseJobs)
        let data = scheduler.ganttData(for: displayedSequence)
        
        VStack(alignment: .leading, spacing: 14) {
            Text("График Ганта").font(.headline)
            
            HStack(spacing: 10) {
                Button("Без изменений")
                {
                    selectedMode = 0
                }
                    .padding(8)
                    .background(selectedMode == 0 ? Color
                        .blue
                        .opacity(0.25) : Color
                        .gray
                        .opacity(0.15))
                    .cornerRadius(8)
                
                Button("Алгоритм Джонсона") {
                    selectedMode = 1
                }
                    .padding(8)
                    .background(selectedMode == 1 ? Color
                        .blue
                        .opacity(0.25) : Color
                        .gray
                        .opacity(0.15))
                    .cornerRadius(8)
                
                Button("Полный перебор") {
                    selectedMode = 2
                }
                    .padding(8)
                    .background(selectedMode == 2 ? Color
                        .blue
                        .opacity(0.25) : Color
                        .gray
                        .opacity(0.15))
                    .cornerRadius(8)
            }
            
            Text("Порядок: " + displayedSequence.map {
                "\($0.id)"
            }
                .joined(separator: " → "))
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            ScrollView(.horizontal) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Станок A:")
                    GanttRowTwo(squares: data.machineA, squareSize: squareSize, spacing: spacingBetween)
                    Text("Станок B:")
                    GanttRowTwo(squares: data.machineB, squareSize: squareSize, spacing: spacingBetween)
                }
            }
            
            Text("T(s) = \(scheduler.totalTime(for: displayedSequence))")
                .font(.headline)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
