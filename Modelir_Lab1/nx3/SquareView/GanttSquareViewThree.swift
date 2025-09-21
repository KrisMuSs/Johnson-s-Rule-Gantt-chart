

import SwiftUI

// Визуал одного квадратика Ганта
// Подпись выводится только для центрального квадратика блока (position == blockSize/2)
// При этом высота подписи резервируется одинаковая для всех квадратов
struct GanttSquareViewThree: View {
    let square: GanttSquareModelThree
    let squareSize: CGSize
    
    var body: some View {
        VStack(spacing: 0) {
            // Центрируем подпись по середине блока, показываем только для центрального квадрата
            if square.position == square.blockSize / 2 {
                Text(square.label)
                    .font(.caption2)
                // Фиксируем высоту, чтобы не сдвигать квадраты при появлении текста
                    .frame(height: squareSize.height * 0.6, alignment: .bottom)
            } else {
                Spacer()
                    .frame(height: squareSize.height * 0.6)
            }
            
            // Сам квадратик
            Rectangle()
                .fill(square.color)
                .frame(width: squareSize.width, height: squareSize.height)
                .border(Color.black, width: 0.5)
        }
    }
}

