import Foundation

// The rules behind a break and the day's feedback, kept to Foundation so the tests can
// compile them. Why each rule is what it is: docs/EVIDENCE.md.

// MARK: - The break routine

/// What a break asks of you at a given moment. A short break: look across the room, then
/// close your eyes, squeeze gently and open, twice (complete blinks; Kim 2021, Wolffsohn
/// 2025). A long break: its desk moves when they're on (one in the chair, one standing),
/// then stand up, refill your water, look out of a window, and the same two blinks to finish.
enum BreakStep: Equatable {
    case lookAway
    case move(DeskMove)
    /// Out of the chair, with the standing move named so it isn't a surprise.
    case getUp(next: DeskMove)
    case standUp
    case blink(cycle: Int, of: Int, phase: BlinkPhase)

    enum BlinkPhase: Equatable { case close, squeeze, open }

    var title: String {
        switch self {
        case .lookAway: return String(localized: "Look across the room")
        case let .move(move): return move.title
        case .getUp: return String(localized: "Stand up")
        case .standUp: return String(localized: "Stand up and move")
        case .blink(_, _, .close): return String(localized: "Close your eyes")
        case .blink(_, _, .squeeze): return String(localized: "Squeeze gently")
        case .blink(_, _, .open): return String(localized: "Open slowly")
        }
    }

    var detail: String {
        switch self {
        case .lookAway: return String(localized: "Find something 3 metres away or more: a window, a doorway, the far wall.")
        case let .move(move): return move.detail
        case let .getUp(next): return String(localized: "Next: \(next.title)")
        case .standUp: return String(localized: "Refill your water and look out of a window for a while.")
        case let .blink(cycle, total, _): return total > 1 ? String(localized: "Slow blink \(cycle) of \(total)") : String(localized: "One slow, full blink")
        }
    }

    var symbol: String {
        switch self {
        case .lookAway: return "binoculars"
        case let .move(move): return move.isStanding ? "figure.stand" : "figure.arms.open"
        case .getUp: return "figure.stand"
        case .standUp: return "figure.walk"
        case .blink(_, _, .open): return "eye"
        case .blink: return "eye.slash"
        }
    }

    var isBlink: Bool {
        if case .blink = self { return true }
        return false
    }
}

enum BreakGuide {
    /// One complete blink: 2 s closed, 2 s squeezing, 1 s to open.
    static let blinkCycle: TimeInterval = 5
    static let blinks = 2

    /// Two blinks when the break leaves time to look away first, one in a short break,
    /// none in a very short one.
    static func blinkCycles(for duration: TimeInterval) -> Int {
        duration >= 20 ? blinks : duration >= 10 ? 1 : 0
    }

    /// The desk moves need a break with time left to walk about afterwards.
    static func hasRoomForMoves(in duration: TimeInterval) -> Bool {
        duration >= 120
    }

    /// The step `elapsed` seconds into a break of `duration`. A long break opens with its
    /// desk moves, if it has any; the blinks close the break.
    static func step(elapsed: TimeInterval, duration: TimeInterval, isLong: Bool, moves: BreakMoves = .none) -> BreakStep {
        let cycles = blinkCycles(for: duration)
        let blinkStart = duration - Double(cycles) * blinkCycle
        guard cycles > 0, elapsed >= blinkStart else {
            if isLong, hasRoomForMoves(in: duration), let step = moves.step(at: elapsed) { return step }
            return isLong ? .standUp : .lookAway
        }
        let into = elapsed - blinkStart
        let cycle = min(Int(into / blinkCycle), cycles - 1)
        let t = into - Double(cycle) * blinkCycle
        let phase: BreakStep.BlinkPhase = t < 2 ? .close : t < 4 ? .squeeze : .open
        return .blink(cycle: cycle + 1, of: cycles, phase: phase)
    }
}

// MARK: - Desk moves

/// The quiet moves that open a long break: one in the chair for what the desk stiffens
/// (neck, shoulders, upper back, wrists), then one on your feet for what the chair switches
/// off (legs, calves, hips, lower back). With "seated only" the second one stays in the chair
/// too, under the desk. A different pair each time, each small enough for an open office and
/// done without equipment. Why these, and how strong the evidence is for each:
/// docs/EVIDENCE.md §3.
enum DeskMove: String, CaseIterable, Equatable {
    /// Hands behind the head, elbows opened wide and brought back in.
    case chestOpener
    /// Shoulder blades drawn back and together, arms relaxed.
    case shoulderSqueeze
    /// The chin drawn straight back, eyes level.
    case chinTuck
    /// One arm out, the fingers eased back; then the other.
    case wristStretch
    /// Seated, under the desk: heels lifted with the toes on the floor.
    case seatedHeelRaise
    /// Seated, under the desk: one leg straightened and held.
    case legExtension
    /// Down until you touch the chair, and up again.
    case chairSquat
    /// Heels lifted with the toes on the floor.
    case heelRaise
    /// One foot back, hips eased forward; then the other.
    case hipStretch
    /// Hands on the hips, a small arch backwards.
    case backBend

    /// Where a move comes in the break: the first is always for the upper body, in the
    /// chair; the second is for the lower body, on your feet or (seated only) under the desk.
    enum Place { case chair, underDesk, standing }

    var place: Place {
        switch self {
        case .chestOpener, .shoulderSqueeze, .chinTuck, .wristStretch: return .chair
        case .seatedHeelRaise, .legExtension: return .underDesk
        case .chairSquat, .heelRaise, .hipStretch, .backBend: return .standing
        }
    }

    /// Done on your feet, after standing up; the others are done in the chair.
    var isStanding: Bool { place == .standing }

    /// The moves offered: with `seatedOnly`, the ones done sitting down, small enough to
    /// go unnoticed; otherwise the chair ones and the standing ones.
    static func offered(seatedOnly: Bool) -> [DeskMove] {
        allCases.filter { $0.place == .chair || $0.place == (seatedOnly ? .underDesk : .standing) }
    }

    var title: String {
        switch self {
        case .chestOpener: return String(localized: "Open your elbows wide")
        case .shoulderSqueeze: return String(localized: "Squeeze your shoulder blades")
        case .chinTuck: return String(localized: "Draw your chin straight back")
        case .wristStretch: return String(localized: "Stretch your wrists")
        case .legExtension: return String(localized: "Straighten one leg")
        case .chairSquat: return String(localized: "Sit down and stand up")
        case .heelRaise, .seatedHeelRaise: return String(localized: "Lift your heels")
        case .hipStretch: return String(localized: "Stretch your hips")
        case .backBend: return String(localized: "Lean back gently")
        }
    }

    var detail: String {
        switch self {
        case .chestOpener: return String(localized: "Hands behind your head. Elbows wide, then back in, slowly.")
        case .shoulderSqueeze: return String(localized: "Arms relaxed. Draw them back and together, hold, let go.")
        case .chinTuck: return String(localized: "Eyes level, head gliding back. Hold, then relax.")
        case .wristStretch: return String(localized: "Arm out, fingers eased back with the other hand. Then swap.")
        case .seatedHeelRaise: return String(localized: "Feet flat under the desk. Lift your heels slowly, lower slowly.")
        case .legExtension: return String(localized: "Under the desk, lift one foot until the knee is straight. Hold, then swap.")
        case .chairSquat: return String(localized: "Lower slowly until you touch the chair, then rise.")
        case .heelRaise: return String(localized: "Toes on the floor. Rise slowly, lower slowly.")
        case .hipStretch: return String(localized: "Step one foot back and ease your hips forward. Then swap.")
        case .backBend: return String(localized: "Hands on your hips. Arch back a little, then straighten.")
        }
    }

    /// The part of the body it is for.
    var area: String {
        switch self {
        case .chestOpener: return String(localized: "Chest and shoulders")
        case .shoulderSqueeze: return String(localized: "Upper back")
        case .chinTuck: return String(localized: "Neck")
        case .wristStretch: return String(localized: "Wrists and forearms")
        case .legExtension: return String(localized: "Thighs and knees")
        case .chairSquat: return String(localized: "Legs")
        case .heelRaise, .seatedHeelRaise: return String(localized: "Calves and circulation")
        case .hipStretch: return String(localized: "Hips")
        case .backBend: return String(localized: "Lower back")
        }
    }

    var reps: Int {
        switch self {
        case .chairSquat, .heelRaise, .seatedHeelRaise: return 10
        case .wristStretch, .hipStretch: return 2   // once each side
        case .legExtension: return 4                // twice each side
        default: return 5
        }
    }

    /// One repetition: seconds going into the position, holding it, and coming back.
    var tempo: (into: Double, hold: Double, back: Double) {
        switch self {
        case .chestOpener, .backBend: return (3, 2, 3)
        case .shoulderSqueeze, .chinTuck: return (2, 5, 1)
        case .wristStretch, .hipStretch: return (2, 16, 2)
        case .legExtension: return (2, 6, 2)
        case .chairSquat: return (2, 0.5, 1.5)
        case .heelRaise, .seatedHeelRaise: return (1.5, 1, 1.5)
        }
    }

    var repSeconds: TimeInterval { tempo.into + tempo.hold + tempo.back }
    /// 40 seconds, whichever move it is.
    var seconds: TimeInterval { Double(reps) * repSeconds }

    /// The repetition under way `elapsed` seconds in, from 1.
    func rep(at elapsed: TimeInterval) -> Int {
        min(max(Int(elapsed / repSeconds), 0), reps - 1) + 1
    }

    /// How far into the position the body is, from 0 (at rest) to 1 (fully there),
    /// `elapsed` seconds in. Eased at both ends, so the figure never jerks.
    func extent(at elapsed: TimeInterval) -> Double {
        guard elapsed >= 0, elapsed < seconds else { return 0 }
        let t = elapsed.truncatingRemainder(dividingBy: repSeconds)
        let tempo = tempo
        func ease(_ x: Double) -> Double { x * x * (3 - 2 * x) }
        if t < tempo.into { return ease(t / tempo.into) }
        if t < tempo.into + tempo.hold { return 1 }
        return ease(1 - (t - tempo.into - tempo.hold) / tempo.back)
    }
}

/// The moves one long break opens with: one for the upper body in the chair, then one for
/// the lower body, on your feet or under the desk.
struct BreakMoves: Equatable {
    var first: DeskMove?
    var second: DeskMove?

    static let none = BreakMoves()
    var isEmpty: Bool { first == nil && second == nil }

    /// Time to get out of the chair before a standing move begins.
    static let riseSeconds: TimeInterval = 6

    /// When the second move begins, in seconds from the start of the break.
    var secondStart: TimeInterval { (first?.seconds ?? 0) + (second?.isStanding == true ? Self.riseSeconds : 0) }
    /// When the first move shown has been shown to its end.
    var firstMoveEnd: TimeInterval { first?.seconds ?? secondStart + (second?.seconds ?? 0) }

    /// What the moves ask for `elapsed` seconds into the break; nil once they're done.
    func step(at elapsed: TimeInterval) -> BreakStep? {
        if let first, elapsed < first.seconds { return .move(first) }
        guard let second else { return nil }
        if elapsed < secondStart { return .getUp(next: second) }
        return elapsed < secondStart + second.seconds ? .move(second) : nil
    }

    /// Seconds into the move under way, for its figure and its count.
    func moveElapsed(at elapsed: TimeInterval) -> TimeInterval {
        if let first, elapsed < first.seconds { return elapsed }
        return max(elapsed - secondStart, 0)
    }

    /// The pair for the nth long break. Each list takes its turn, and the second one slips
    /// a place each time round so the pairs change too.
    static func turn(_ count: Int, among enabled: [DeskMove] = DeskMove.allCases, seatedOnly: Bool = false) -> BreakMoves {
        let offered = DeskMove.offered(seatedOnly: seatedOnly).filter(enabled.contains)
        let first = offered.filter { $0.place == .chair }
        let second = offered.filter { $0.place != .chair }
        let n = max(count, 0)
        return BreakMoves(first: first.isEmpty ? nil : first[n % first.count],
                          second: second.isEmpty ? nil : second[(n + n / max(first.count, 1)) % second.count])
    }
}

// MARK: - Daily break goal

/// The day's break goal, from the shift: three quarters of the breaks it holds, so a day
/// with a few skipped still meets it.
enum BreakGoal {
    /// Breaks in `shiftMinutes` of work at this rhythm, long breaks included.
    static func scheduled(shiftMinutes: Int, workMinutes: Int, breakSeconds: Int, longEvery: Int, longMinutes: Int) -> Int {
        let work = Double(max(workMinutes, 1))
        let short = Double(breakSeconds) / 60
        // The average break, with every Nth one long
        let averageBreak = longEvery > 0
            ? (short * Double(longEvery - 1) + Double(longMinutes)) / Double(longEvery)
            : short
        return Int(Double(max(shiftMinutes, 0)) / (work + averageBreak))
    }

    static func fromShift(shiftMinutes: Int, workMinutes: Int, breakSeconds: Int, longEvery: Int, longMinutes: Int) -> Int {
        let breaks = scheduled(shiftMinutes: shiftMinutes, workMinutes: workMinutes, breakSeconds: breakSeconds,
                               longEvery: longEvery, longMinutes: longMinutes)
        return max(Int((Double(breaks) * 0.75).rounded()), 1)
    }
}

// MARK: - Streak

/// Work days in a row with at least one break. Days off don't count either way, today
/// doesn't break it while it's still under way, and one missed work day in any seven is
/// forgiven: a single miss doesn't undo a habit (Lally 2010), and a broken streak puts
/// people off more than a repairable one (Silverman & Barasch 2023).
enum Streak {
    static func workDays(withBreaks days: Set<Date>, workdays: Set<Int>, today: Date,
                         calendar: Calendar, graceEvery: Int = 7) -> Int {
        guard let earliest = days.min() else { return 0 }
        var day = calendar.startOfDay(for: today)
        let start = day
        var count = 0
        var walked = 0
        var lastGrace: Int?

        while day >= calendar.startOfDay(for: earliest) {
            defer { day = calendar.date(byAdding: .day, value: -1, to: day) ?? earliest.addingTimeInterval(-1) }
            let weekday = calendar.component(.weekday, from: day)
            guard workdays.isEmpty || workdays.contains(weekday) else { continue }

            if days.contains(day) {
                count += 1
                walked += 1
            } else if day == start {
                continue   // today, still under way
            } else if count > 0 || walked == 0, lastGrace.map({ walked - $0 >= graceEvery }) ?? true {
                lastGrace = walked
                walked += 1
            } else {
                break
            }
        }
        return count
    }
}
