

import SwiftUI

// Модель квадрата на графике Ганта с информацией о позиции и размере блока
struct GanttSquareModelTwo: Identifiable {
    let id = UUID()
    let label: String
    let color: Color
    let jobId: Int
    let position: Int   // позиция квадратика в блоке
    let blockSize: Int  // длина блока
}
