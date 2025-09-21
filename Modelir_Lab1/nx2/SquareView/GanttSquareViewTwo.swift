
import SwiftUI


// Визуал одного квадратика Ганта
// Подпись выводится только для центрального квадратика блока
struct GanttSquareViewTwo: View {
    let square: GanttSquareModelTwo
    let squareSize: CGSize
    
    var body: some View {
        VStack(spacing: 0) {
            // Показываем подпись только в центре блока
            if square.position == square.blockSize / 2 {
                Text(square.label)
                    .font(.caption2)
                    .frame(height: squareSize.height * 0.6, alignment: .bottom)
            } else {
                Spacer().frame(height: squareSize.height * 0.6)
            }
            Rectangle()
                .fill(square.color)
                .frame(width: squareSize.width, height: squareSize.height)
                .border(Color.black, width: 0.5)
        }
    }
}
