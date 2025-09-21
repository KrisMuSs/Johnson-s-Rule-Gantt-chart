

import SwiftUI

// 3 станка, Джонсон через G=a+b и H=b+c, полный перебор

struct ThreeMachineScheduler {
    let jobs: [JobThree]
    
    // исходный порядок
    var originalOrder: [JobThree]
    {
        jobs
    }
    
    // порядок по модифицированному правилу Джонсона (сведение к G = a+b, H = b+c)
    
    // Gi = ai + bi, Hi = bi + ci
    // Первая группа: G <= H -> сортировка по G (возрастание)
    // Вторая группа: G > H -> сортировка по H (убывание)
    var johnsonOrder: [JobThree] {
        let group1 = jobs.filter {
            ($0.a + $0.b) <= ($0.b + $0.c)
        }
            .sorted
        {
            ($0.a + $0.b) < ($1.a + $1.b)
        } // по G возрастание
        let group2 = jobs.filter
        {
            ($0.a + $0.b) > ($0.b + $0.c)
        }
        .sorted {
            ($0.b + $0.c) > ($1.b + $1.c)
        } // по H убывание
        return group1 + group2
    }
    
    // Полный перебор. Возвращает последовательность с минимальным T
    var permutationOrder: [JobThree] {
        var bestSequence = jobs
        var minTime = Int.max
        for seq in permuteJobs(jobs) {
            let t = totalTime(for: seq)
            if t < minTime {
                minTime = t
                bestSequence = seq
            }
        }
        return bestSequence
    }
    
    // Рекурсивная генерация всех перестановок массива JobThree
    
    private func permuteJobs(_ array: [JobThree]) -> [[JobThree]] {
        if array.isEmpty { return [[]] }
        var result: [[JobThree]] = []
        for (index, element) in array.enumerated() {
            var rest = array
            rest.remove(at: index)
            let perms = permuteJobs(rest)
            for p in perms {
                var r = [element]
                r.append(contentsOf: p)
                result.append(r)
            }
        }
        return result
    }
    
    // Строим массив квадратиков для станков A,B,C по заданной последовательности
    
    // Алгоритм моделирует прохождение по времени:
    // станок A выполняет последовательно ai
    // станок B начинает работу job i не раньше, чем A завершит этот job и B освободится
    // аналогично для станка C
    // В результате получаем три массива GanttSquareModelThree для визуализации
    
    func ganttData(for sequence: [JobThree]) -> (machineA: [GanttSquareModelThree],
                                                 machineB: [GanttSquareModelThree],
                                                 machineC: [GanttSquareModelThree]) {
        var machineA: [GanttSquareModelThree] = []
        var machineB: [GanttSquareModelThree] = []
        var machineC: [GanttSquareModelThree] = []
        
        // длина массива = текущее время
        var timeA = 0
        var timeB = 0
        var timeC = 0
        
        for job in sequence {
            // Станок A добавляем ai квадратиков подряд
            for i in 0..<job.a {
                machineA.append(
                    GanttSquareModelThree(
                        label: "a\(job.id)",
                        color: colorForJob(job.id),
                        jobId: job.id,
                        position: i,
                        blockSize: job.a
                    ))
            }
            timeA += job.a
            
            // Станок B с возможным простоем (если B свободен раньше, чем A завершит)
            if timeB < timeA {
                let waitingTime = timeA - timeB
                for i in 0..<waitingTime {
                    // метим простой как x(jobId) - жёлтый
                    machineB.append(
                        GanttSquareModelThree(
                            label: "x\(job.id)",
                            color: .yellow,
                            jobId: job.id,
                            position: i,
                            blockSize: waitingTime
                        ))
                }
                timeB = timeA
            }
            // затем bi квадратиков для работы на B
            for i in 0..<job.b {
                machineB.append(
                    GanttSquareModelThree(
                        label: "b\(job.id)",
                        color: colorForJob(job.id),
                        jobId: job.id,
                        position: i,
                        blockSize: job.b
                    ))
            }
            timeB += job.b
            
            // Станок С с возможным простоем (если С свободен раньше, чем B завершит)
            if timeC < timeB {
                let waitingTime = timeB - timeC
                for i in 0..<waitingTime {
                    machineC.append(
                        GanttSquareModelThree(
                            label: "y\(job.id)",
                            color: .orange,
                            jobId: job.id,
                            position: i,
                            blockSize: waitingTime
                        ))
                }
                timeC = timeB
            }
            // затем ci квадратиков для работы на C
            for i in 0..<job.c {
                machineC.append(
                    GanttSquareModelThree(
                        label: "c\(job.id)",
                        color: colorForJob(job.id),
                        jobId: job.id,
                        position: i,
                        blockSize: job.c
                    ))
            }
            timeC += job.c
        }
        
        return (machineA, machineB, machineC)
    }
    
    // Время окончания всех деталей это длина ряда станка C
    func totalTime(for sequence: [JobThree]) -> Int {
        ganttData(for: sequence).machineC.count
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
}
