

import SwiftUI

// Ряд Ганта. Горизонтальная полоса для одного станка
// Принимает массив квадратиков и размер одного квадратика
struct GanttRowThree: View {
    let squares: [GanttSquareModelThree]
    let squareSize: CGSize
    let spacing: CGFloat
    
    var body: some View {
        HStack(spacing: spacing) {
            ForEach(squares) { square in
                GanttSquareViewThree(square: square, squareSize: squareSize)
            }
        }
    }
}
