

import SwiftUI


// Модель квадрата для нахождения центра подписи детали
struct GanttSquareModelThree: Identifiable {
    let id = UUID()
    let label: String
    let color: Color
    let jobId: Int
    let position: Int   // позиция квадрата внутри блока
    let blockSize: Int  // количество квадратиков в этом блоке
}
