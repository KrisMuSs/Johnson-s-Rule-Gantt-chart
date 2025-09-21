import SwiftUI

// Режимы отображения: исходный порядок, Джонсон, полный перебор
enum GanttMode {
    case original
    case johnson
    case permutations
}

struct ContentViewThree: View {
    // Данные с которыми мы работаем
    let baseJobs: [JobThree] = [
        JobThree(id: 1, a: 10, b: 6, c: 6),
        JobThree(id: 2, a: 7,  b: 5, c: 8),
        JobThree(id: 3, a: 9,  b: 3, c: 7),
        JobThree(id: 4, a: 11,  b: 1, c: 11),
        JobThree(id: 5, a: 5,  b: 5, c: 9)
    ]
    
    // Выбранный режим
    @State private var selectedMode: GanttMode = .original
    
    // Параметры для внешнего вида. Ширина/высота квадратика и отступ
    private let squareWidth: CGFloat = 10
    private let squareHeight: CGFloat = 12
    private let spacingBetween: CGFloat = 1
    
    var body: some View {
        let scheduler = ThreeMachineScheduler(jobs: baseJobs)
        
        // Выбираем последовательность по текущему режиму
        let sequence: [JobThree] = {
            switch selectedMode {
            case .original:
                return scheduler.originalOrder
            case .johnson:
                return scheduler.johnsonOrder
            case .permutations:
                return scheduler.permutationOrder
            }
        }()
        
        let data = scheduler.ganttData(for: sequence)
        let scheduleLength = scheduler.totalTime(for: sequence)
        
        VStack(alignment: .leading, spacing: 12) {
            Text("График Ганта (3 станка)")
                .font(.headline)
            
            // Кнопки выбора режима
            HStack(spacing: 12) {
                Button(action: { selectedMode = .original }) {
                    Text("Без изменений")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(selectedMode == .original ? Color
                            .blue
                            .opacity(0.25) : Color
                            .gray
                            .opacity(0.15))
                        .cornerRadius(8)
                }
                
                Button(action: { selectedMode = .johnson }) {
                    Text("Алгоритм Джонсона")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(selectedMode == .johnson ? Color
                            .blue
                            .opacity(0.25) : Color
                            .gray
                            .opacity(0.15))
                        .cornerRadius(8)
                }
                
                Button(action: { selectedMode = .permutations }) {
                    Text("Полный перебор")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(selectedMode == .permutations ? Color
                            .blue
                            .opacity(0.25) : Color
                            .gray
                            .opacity(0.15))
                        .cornerRadius(8)
                }
                
                Spacer()
                
                
            }
            
            Text("Порядок: " + sequence.map {
                "\($0.id)"
            }
                .joined(separator: " → "))
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            ScrollView(.horizontal) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Станок A:")
                    GanttRowThree(squares: data.machineA, squareSize: CGSize(width: squareWidth, height: squareHeight), spacing: spacingBetween)
                    
                    Text("Станок B:")
                    GanttRowThree(squares: data.machineB, squareSize: CGSize(width: squareWidth, height: squareHeight), spacing: spacingBetween)
                    
                    Text("Станок C:")
                    GanttRowThree(squares: data.machineC, squareSize: CGSize(width: squareWidth, height: squareHeight), spacing: spacingBetween)
                }
                .padding(.vertical, 6)
            }
            .background(Color(.systemBackground))
            .cornerRadius(6)
            
            Text("T(s) = \(scheduleLength)")
                .font(.subheadline)
                .bold()
            
            Spacer()
            
        }
        .padding()
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    ContentViewThree()
}
