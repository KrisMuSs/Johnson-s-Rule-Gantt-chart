

import SwiftUI

// Логика алгоритма Джонсона и полного перебора
struct JohnsonScheduler {
    let jobs: [Job]
    
    // Исходный порядок
    var originalOrder: [Job] { jobs }
    
    // Алгоритм Джонсона для nx2
    var johnsonOrder: [Job] {
        let group1 = jobs.filter
        {
            $0.a <= $0.b
        }
        .sorted {
            $0.a < $1.a
        }
        let group2 = jobs.filter {
            $0.a > $0.b
        }
        .sorted
        {
            $0.b > $1.b
        }
        return group1 + group2
    }
    
    // Полный перебор. Ищем последовательность с минимальным временем выполнения
    var permutationOrder: [Job] {
        var bestSequence = jobs
        var minTime = Int.max
        let all = permute(jobs)
        for perm in all {
            let t = totalTime(for: perm)
            if t < minTime {
                minTime = t
                bestSequence = perm
            }
        }
        return bestSequence
    }
    
    // Генерация всех перестановок для [Job]
    private func permute(_ array: [Job]) -> [[Job]] {
        if array.isEmpty { return [[]] }
        var result: [[Job]] = []
        for (index, element) in array.enumerated() {
            var rest = array
            rest.remove(at: index)
            let permsOfRest = permute(rest)
            for p in permsOfRest {
                var r = [element]
                r.append(contentsOf: p)
                result.append(r)
            }
        }
        return result
    }
    
    // Построение данных для Ганта
    func ganttData(for sequence: [Job]) -> (machineA: [GanttSquareModelTwo], machineB: [GanttSquareModelTwo]) {
        var machineA: [GanttSquareModelTwo] = []
        var machineB: [GanttSquareModelTwo] = []
        var timeB = 0
        
        for job in sequence {
            // Станок A
            for i in 0..<job.a {
                machineA.append(GanttSquareModelTwo(
                    label: "a\(job.id)",
                    color: colorForJob(job.id),
                    jobId: job.id,
                    position: i,
                    blockSize: job.a
                ))
            }
            
            // Станок B для простоя
            if timeB < machineA.count {
                let idle = machineA.count - timeB
                for i in 0..<idle {
                    machineB.append(GanttSquareModelTwo(
                        label: "x\(job.id)",
                        color: .yellow,
                        jobId: job.id,
                        position: i,
                        blockSize: idle
                    ))
                }
                timeB = machineA.count
            }
            
            // Станок B
            for i in 0..<job.b {
                machineB.append(GanttSquareModelTwo(
                    label: "b\(job.id)",
                    color: colorForJob(job.id),
                    jobId: job.id,
                    position: i,
                    blockSize: job.b
                ))
            }
            timeB += job.b
        }
        return (machineA, machineB)
    }
    
    
    func colorForJob(_ id: Int) -> Color {
        switch id {
        case 1: return .red
        case 2: return .green
        case 3: return .blue
        case 4: return .brown
        case 5: return .purple
        default: return .gray
        }
    }
    
    // Время завершения всех деталей длина machineB
    func totalTime(for sequence: [Job]) -> Int {
        return ganttData(for: sequence).machineB.count
    }
}
