
import SwiftUI

// Строка Ганта
struct GanttRowTwo: View {
    let squares: [GanttSquareModelTwo]
    let squareSize: CGSize
    let spacing: CGFloat
    
    var body: some View {
        HStack(spacing: spacing) {
            ForEach(squares) { square in
                GanttSquareViewTwo(square: square, squareSize: squareSize)
            }
        }
    }
}
