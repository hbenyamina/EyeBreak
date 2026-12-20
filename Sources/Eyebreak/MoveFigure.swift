import SwiftUI

// How to do a desk move, shown rather than described: a jointed drawing puppet, the kind
// artists pose, with a person's proportions and no face or detail. It is framed on the part
// of the body the move is about (the legs for a leg move, the upper body for the neck), the
// body is ink, the part you move is the accent, and the only motion is the move itself at
// the pace it should be done. Solid colours, like the rest.

// MARK: - Puppet

/// One piece of the puppet: a rounded solid, and whether it is the part the move is about.
struct PuppetPart {
    var path: Path
    var accent = false
}

/// The puppet at one moment of a move, in a 100 × 100 frame, back to front.
struct MoveShapes {
    var parts: [PuppetPart] = []
    /// The floor, a chair, a line to reach: hairlines.
    var props = Path()

    /// `extent` runs from 0 (at rest) to 1 (fully in the position).
    init(_ move: DeskMove, extent: Double) {
        let e = CGFloat(min(max(extent, 0), 1))
        switch move {
        case .chestOpener: chestOpener(e)
        case .shoulderSqueeze: shoulderSqueeze(e)
        case .chinTuck: chinTuck(e)
        case .wristStretch: wristStretch(e)
        case .seatedHeelRaise: seatedHeelRaise(e)
        case .legExtension: legExtension(e)
        case .chairSquat: chairSquat(e)
        case .heelRaise: heelRaise(e)
        case .hipStretch: hipStretch(e)
        case .backBend: backBend(e)
        }
    }

    // MARK: Seen from behind

    // The elbows open from beside the head to wide apart, hands behind the head.
    private mutating func chestOpener(_ e: CGFloat) {
        var back = Back()
        for side: CGFloat in [-1, 1] {
            let elbow = mix(P(8.5, -32), P(19.5, -31.5), e)
            back.arms.append(Arm(shoulder: P(side * back.shoulderX, back.shoulderY),
                                 elbow: P(side * elbow.x, elbow.y),
                                 wrist: P(side * 6.5, -37), tip: P(side * 1.6, -38.2)))
        }
        back.armsAccent = true
        back.armsInFront = true
        place(back.parts(), scale: 1.9, at: P(50, 86))
    }

    // The shoulder blades slide towards the spine; the shoulders follow.
    private mutating func shoulderSqueeze(_ e: CGFloat) {
        var back = Back()
        back.shoulderX -= 1.5 * e
        back.shoulderY += 0.5 * e
        for side: CGFloat in [-1, 1] {
            let shoulder = P(back.shoulderX, back.shoulderY)
            let elbow = P(shoulder.x + 1.4 - 2.4 * e, shoulder.y + 14.2 - 1.6 * e)
            let wrist = P(elbow.x + 0.4 + 1.2 * e, elbow.y + 11.8 - 2.4 * e)
            back.arms.append(Arm(shoulder: P(side * shoulder.x, shoulder.y), elbow: P(side * elbow.x, elbow.y),
                                 wrist: P(side * wrist.x, wrist.y), tip: P(side * (wrist.x + 0.4), wrist.y + 5.5)))
        }
        back.blades = e
        place(back.parts(), scale: 1.9, at: P(50, 86))
    }

    // MARK: Seen from the side, facing right

    // The head glides back until it sits over the shoulders.
    private mutating func chinTuck(_ e: CGFloat) {
        var body = Side(hip: P(0, 0))
        body.neck = 30 - 26 * e
        body.headSlide = 2.6 * (1 - e)
        body.accent = [.neck]
        let arm = Arm(shoulder: body.shoulder, upper: 6, fore: 62, hand: 80)
        let scale: CGFloat = 2.05
        let origin = P(44, 92)
        place(body.torso() + arm.parts(), scale: scale, at: origin)
        let x = origin.x + scale * body.shoulder.x
        props = line(P(x, 4), P(x, origin.y + scale * (body.shoulder.y - 8)))
    }

    // One arm out, the other hand easing its fingers back.
    private mutating func wristStretch(_ e: CGFloat) {
        let body = Side(hip: P(0, 0))
        var near = Arm(shoulder: body.shoulder, upper: 70, fore: 94, hand: 96 + 70 * e)
        near.handAccent = true
        let hold = mix(P(near.wrist.x + 1.5, near.wrist.y + 3.4), P(near.tip.x + 1.8, near.tip.y + 0.6), e)
        let farShoulder = P(body.shoulder.x + 4, body.shoulder.y + 0.5)
        let far = Arm(shoulder: farShoulder, reaching: hold, elbowTowards: CGVector(dx: 0, dy: 1), hand: 180 - 30 * e)
        place(far.parts() + body.torso() + near.parts(), scale: 1.85, at: P(24, 92))
    }

    // In the chair, below the waist: the heels lift, the toes stay down.
    private mutating func seatedHeelRaise(_ e: CGFloat) {
        let hip = P(-23, -27)
        let near = Leg(hip: hip, ball: P(5, -1.7), lift: 30 * e)
        let far = Leg(hip: hip, ball: P(0.5, -1.7), lift: 30 * e)
        seatedLegs(hip: hip, far: far, near: near)
    }

    // In the chair, below the waist: one leg straightens and is held.
    private mutating func legExtension(_ e: CGFloat) {
        let hip = P(-23, -27)
        let near = Leg(hip: hip, thigh: 87 + 3 * e, shin: 4 + 78 * e)
        let far = Leg(hip: hip, ball: P(0.5, -1.7), lift: 0)
        seatedLegs(hip: hip, far: far, near: near)
    }

    private mutating func seatedLegs(hip: CGPoint, far: Leg, near: Leg) {
        var body = Side(hip: hip)
        body.lean = 4
        var near = near
        near.accent = [.shin, .foot]
        let scale: CGFloat = 1.75
        let origin = P(52, 90)
        place(far.parts() + body.torso(upTo: .pelvis) + near.parts(), scale: scale, at: origin)
        chair(seatAt: P(hip.x, hip.y + 5.6), scale: scale, origin: origin)
    }

    // Down until the chair is touched, and up.
    private mutating func chairSquat(_ e: CGFloat) {
        let ball = P(9, -1.7)
        let seated = P(-13.5, -25.5)
        var body = Side(hip: mix(P(1.5, -46.6), seated, e))
        body.lean = 34 * e
        body.arch = -6 * e
        body.neck = 6 - 16 * e
        var leg = Leg(hip: body.hip, ball: ball, lift: 0)
        leg.accent = [.thigh, .shin]
        let arm = Arm(shoulder: body.shoulder, upper: 4 + 62 * e, fore: 10 + 74 * e, hand: 12 + 74 * e)
        let scale: CGFloat = 1.02
        let origin = P(52, 93)
        place(body.torso() + leg.parts() + arm.parts(), scale: scale, at: origin)
        chair(seatAt: P(seated.x, seated.y + 5.6), scale: scale, origin: origin)
    }

    // Below the waist: the heels lift, the toes stay down.
    private mutating func heelRaise(_ e: CGFloat) {
        let lift = 28 * e
        var near = Leg(standingOn: P(6, -1.7), lift: lift)
        let hip = P(near.ankle.x + 1, near.ankle.y - Leg.thighLength - Leg.shinLength + 0.4)
        near = Leg(hip: hip, ball: P(6, -1.7), lift: lift)
        near.accent = [.shin, .foot]
        let far = Leg(hip: hip, ball: P(1, -1.7), lift: lift)
        let body = Side(hip: hip)
        let scale: CGFloat = 1.5
        let origin = P(48, 93)
        place(far.parts() + body.torso(upTo: .pelvis) + near.parts(), scale: scale, at: origin)
        floor(scale: scale, origin: origin)
    }

    // A stride: the hips ease forward over the front foot, the back heel up.
    private mutating func hipStretch(_ e: CGFloat) {
        var body = Side(hip: mix(P(-5.5, -42), P(2, -39.5), e))
        body.neck = 4
        let front = Leg(hip: body.hip, ball: P(19, -1.7), lift: 0)
        var back = Leg(hip: body.hip, ball: P(-19, -1.7), lift: 10 + 18 * e)
        back.accent = [.thigh]
        let arm = Arm(shoulder: body.shoulder, reaching: P(body.waist.x + 2.5, body.waist.y + 1.5),
                      elbowTowards: CGVector(dx: -1, dy: 0), hand: 60)
        let scale: CGFloat = 1.02
        let origin = P(50, 93)
        place(front.parts() + body.torso() + back.parts() + arm.parts(), scale: scale, at: origin)
        floor(scale: scale, origin: origin)
    }

    // Hands on the hips, a small arch backwards.
    private mutating func backBend(_ e: CGFloat) {
        var body = Side(hip: P(1 + 2.5 * e, -46.6))
        body.lean = -5 * e
        body.arch = -20 * e
        body.neck = 6 - 16 * e
        body.accent = [.chest, .pelvis]
        let leg = Leg(hip: body.hip, ball: P(8, -1.7), lift: 0)
        let arm = Arm(shoulder: body.shoulder, reaching: P(body.waist.x - 2.5, body.waist.y + 2.5),
                      elbowTowards: CGVector(dx: -1, dy: 0), hand: 20)
        let scale: CGFloat = 1.02
        let origin = P(50, 93)
        // The arm goes behind the back it supports
        place(arm.parts() + leg.parts() + body.torso(), scale: scale, at: origin)
        floor(scale: scale, origin: origin)
    }

    // MARK: Placing

    private mutating func place(_ pieces: [PuppetPart], scale: CGFloat, at origin: CGPoint) {
        let transform = CGAffineTransform(a: scale, b: 0, c: 0, d: scale, tx: origin.x, ty: origin.y)
        parts += pieces.map { PuppetPart(path: $0.path.applying(transform), accent: $0.accent) }
    }

    private mutating func floor(scale: CGFloat, origin: CGPoint) {
        props.addPath(line(P(8, origin.y + 0.9), P(92, origin.y + 0.9)))
    }

    /// A chair under a seat height, and the floor it stands on.
    private mutating func chair(seatAt seat: CGPoint, scale: CGFloat, origin: CGPoint) {
        let y = origin.y + scale * seat.y + 0.9
        let back = origin.x + scale * (seat.x - 9)
        let front = origin.x + scale * (seat.x + 10)
        props.addPath(line(P(back, y - scale * 24), P(back, origin.y + 0.9)))
        props.addPath(line(P(back, y), P(front, y)))
        props.addPath(line(P(front, y), P(front, origin.y + 0.9)))
        floor(scale: scale, origin: origin)
    }
}

// MARK: - Body

// Lengths in the puppet's own units, about 86 from sole to crown: an adult's proportions.
// The floor is y = 0 and up is negative; side views face right.

/// The trunk and head seen from the side.
private struct Side {
    enum Piece: Hashable { case pelvis, chest, neck, head }

    var hip: CGPoint
    /// Degrees the pelvis leans forward, and the chest beyond it (negative arches back).
    var lean: CGFloat = 0
    var arch: CGFloat = 0
    /// Degrees the neck leans forward, and how far the head sits in front of it.
    var neck: CGFloat = 8
    var headSlide: CGFloat = 0
    var accent: Set<Piece> = []

    var waist: CGPoint { along(hip, 9, 180 - lean) }
    var shoulder: CGPoint { along(waist, 16, 180 - lean - arch) }

    func torso(upTo top: Piece = .head) -> [PuppetPart] {
        var parts = [PuppetPart(path: solid(Dot(hip, 5), Dot(waist, 4.7)), accent: accent.contains(.pelvis))]
        guard top != .pelvis else { return parts }
        let direction = 180 - lean - arch
        let middle = along(waist, 8.5, direction - 4)
        let neckBase = along(shoulder, 3.6, direction)
        let neckTop = along(neckBase, 5, 180 - neck - lean - arch)
        let crown = P(neckTop.x + 0.8 + headSlide, neckTop.y - 4.4)
        parts.append(PuppetPart(path: solid(Dot(neckBase, 2.6), Dot(neckTop, 2.4)), accent: accent.contains(.neck)))
        parts.append(PuppetPart(path: solid(Dot(waist, 4.6), Dot(middle, 6.1), Dot(shoulder, 5.5)), accent: accent.contains(.chest)))
        parts.append(PuppetPart(path: solid(Dot(crown, 5.4), Dot(P(crown.x + 2.1, crown.y + 4.5), 3)), accent: accent.contains(.head)))
        return parts
    }
}

/// The trunk, head and both arms seen from behind.
private struct Back {
    var shoulderX: CGFloat = 11.2
    var shoulderY: CGFloat = -22.8
    var arms: [Arm] = []
    var armsAccent = false
    /// Hands behind the head are nearer to us than the head.
    var armsInFront = false
    /// How far the shoulder blades are drawn together, 0 to 1; nil leaves them out.
    var blades: CGFloat?

    func parts() -> [PuppetPart] {
        var arms = arms
        if armsAccent { for index in arms.indices { arms[index].accent = true } }
        let chestX = shoulderX - 3
        var parts = armsInFront ? [] : arms.flatMap { $0.parts() }
        parts += [
            PuppetPart(path: solid(Dot(P(-5.6, 0), 4.6), Dot(P(5.6, 0), 4.6), Dot(P(-5, -8), 4.2), Dot(P(5, -8), 4.2))),
            PuppetPart(path: solid(Dot(P(0, -27), 2.7), Dot(P(0, -31.2), 2.5))),
            PuppetPart(path: solid(Dot(P(-4.8, -10), 4), Dot(P(4.8, -10), 4), Dot(P(-chestX, -22.4), 4.6), Dot(P(chestX, -22.4), 4.6))),
            PuppetPart(path: solid(Dot(P(0, -37.2), 5.2), Dot(P(0, -33.6), 4))),
        ]
        if let blades {
            for side: CGFloat in [-1, 1] {
                parts.append(PuppetPart(path: solid(Dot(P(side * (5.4 - 2.6 * blades), -20.6), 1), Dot(P(side * (6.6 - 3 * blades), -13.4), 1)),
                                        accent: true))
            }
        }
        if armsInFront { parts += arms.flatMap { $0.parts() } }
        return parts
    }
}

private struct Arm {
    static let upperLength: CGFloat = 14.5
    static let foreLength: CGFloat = 12
    static let handLength: CGFloat = 5.5

    var shoulder, elbow, wrist, tip: CGPoint
    var accent = false
    var handAccent = false

    init(shoulder: CGPoint, elbow: CGPoint, wrist: CGPoint, tip: CGPoint) {
        (self.shoulder, self.elbow, self.wrist, self.tip) = (shoulder, elbow, wrist, tip)
    }

    /// Posed by its angles, in degrees from hanging straight down, forward positive.
    init(shoulder: CGPoint, upper: CGFloat, fore: CGFloat, hand: CGFloat) {
        let elbow = along(shoulder, Self.upperLength, upper)
        let wrist = along(elbow, Self.foreLength, fore)
        self.init(shoulder: shoulder, elbow: elbow, wrist: wrist, tip: along(wrist, Self.handLength, hand))
    }

    /// Posed by where the wrist is, the elbow bending towards `elbowTowards`.
    init(shoulder: CGPoint, reaching wrist: CGPoint, elbowTowards: CGVector, hand: CGFloat) {
        let elbow = joint(from: shoulder, to: wrist, Self.upperLength, Self.foreLength, towards: elbowTowards)
        self.init(shoulder: shoulder, elbow: elbow, wrist: wrist, tip: along(wrist, Self.handLength, hand))
    }

    func parts() -> [PuppetPart] {
        [
            PuppetPart(path: solid(Dot(shoulder, 2.9), Dot(elbow, 2.3)), accent: accent),
            PuppetPart(path: solid(Dot(elbow, 2.2), Dot(wrist, 1.7)), accent: accent),
            PuppetPart(path: solid(Dot(wrist, 1.9), Dot(tip, 1.5)), accent: accent || handAccent),
        ]
    }
}

private struct Leg {
    enum Piece: Hashable { case thigh, shin, foot }

    static let thighLength: CGFloat = 21
    static let shinLength: CGFloat = 20.5
    /// From the ball of the foot back up to the ankle, with the foot flat.
    private static let ballToAnkle = CGVector(dx: -7, dy: -3.6)

    var hip, knee, ankle, heel, ball, toe: CGPoint
    var accent: Set<Piece> = []

    /// A foot planted on its ball, the heel lifted by `lift` degrees: the ankle alone.
    init(standingOn ball: CGPoint, lift: CGFloat) {
        let ankle = P(ball.x + turned(Self.ballToAnkle, lift).dx, ball.y + turned(Self.ballToAnkle, lift).dy)
        (hip, knee, self.ankle, heel, self.ball, toe) = (ankle, ankle, ankle, ankle, ball, ball)
    }

    /// A leg from a hip to a planted foot, the knee bending forward as far as it must.
    init(hip: CGPoint, ball: CGPoint, lift: CGFloat) {
        let up = turned(Self.ballToAnkle, lift)
        let back = turned(CGVector(dx: -9.4, dy: -0.4), lift)
        self.hip = hip
        self.ball = ball
        ankle = P(ball.x + up.dx, ball.y + up.dy)
        heel = P(ball.x + back.dx, ball.y + back.dy)
        toe = P(ball.x + 3.6, ball.y + 0.2)
        knee = joint(from: hip, to: ankle, Self.thighLength, Self.shinLength, towards: CGVector(dx: 1, dy: -0.15))
    }

    /// A leg posed by its angles, in degrees from hanging straight down, forward positive;
    /// the foot stays square to the shin.
    init(hip: CGPoint, thigh: CGFloat, shin: CGFloat) {
        self.hip = hip
        knee = along(hip, Self.thighLength, thigh)
        ankle = along(knee, Self.shinLength, shin)
        let toBall = turned(CGVector(dx: 7, dy: 3.6), -shin)
        let toHeel = turned(CGVector(dx: -2.4, dy: 3.2), -shin)
        let toToe = turned(CGVector(dx: 10.6, dy: 3.8), -shin)
        ball = P(ankle.x + toBall.dx, ankle.y + toBall.dy)
        heel = P(ankle.x + toHeel.dx, ankle.y + toHeel.dy)
        toe = P(ankle.x + toToe.dx, ankle.y + toToe.dy)
    }

    func parts() -> [PuppetPart] {
        // The calf: a little behind the shin, a third of the way down
        let dx = (ankle.x - knee.x) / Self.shinLength, dy = (ankle.y - knee.y) / Self.shinLength
        let calf = P(knee.x + 6.5 * dx - 1.1 * dy, knee.y + 6.5 * dy + 1.1 * dx)
        return [
            PuppetPart(path: solid(Dot(hip, 4.4), Dot(knee, 3.2)), accent: accent.contains(.thigh)),
            PuppetPart(path: solid(Dot(heel, 2), Dot(ankle, 2), Dot(ball, 1.7)), accent: accent.contains(.foot)),
            PuppetPart(path: solid(Dot(ball, 1.6), Dot(toe, 1.3)), accent: accent.contains(.foot)),
            PuppetPart(path: solid(Dot(knee, 3), Dot(calf, 3.2), Dot(ankle, 2)), accent: accent.contains(.shin)),
        ]
    }
}

// MARK: - Pieces

private func P(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }

private struct Dot {
    let centre: CGPoint
    let radius: CGFloat
    init(_ centre: CGPoint, _ radius: CGFloat) { (self.centre, self.radius) = (centre, radius) }
}

/// The rounded solid stretched over a few circles: a limb tapering from one joint to the
/// next, a rib cage, a foot.
private func solid(_ dots: Dot...) -> Path {
    var points: [CGPoint] = []
    for dot in dots {
        for step in 0..<32 {
            let angle = CGFloat(step) / 32 * 2 * .pi
            points.append(P(dot.centre.x + dot.radius * cos(angle), dot.centre.y + dot.radius * sin(angle)))
        }
    }
    points.sort { $0.x == $1.x ? $0.y < $1.y : $0.x < $1.x }
    func turn(_ o: CGPoint, _ a: CGPoint, _ b: CGPoint) -> CGFloat {
        (a.x - o.x) * (b.y - o.y) - (a.y - o.y) * (b.x - o.x)
    }
    func half(_ points: [CGPoint]) -> [CGPoint] {
        var hull: [CGPoint] = []
        for point in points {
            while hull.count >= 2, turn(hull[hull.count - 2], hull[hull.count - 1], point) <= 0 { hull.removeLast() }
            hull.append(point)
        }
        return Array(hull.dropLast())
    }
    var path = Path()
    path.addLines(half(points) + half(points.reversed()))
    path.closeSubpath()
    return path
}

private func line(_ from: CGPoint, _ to: CGPoint) -> Path {
    var path = Path()
    path.move(to: from)
    path.addLine(to: to)
    return path
}

private func mix(_ a: CGPoint, _ b: CGPoint, _ t: CGFloat) -> CGPoint {
    P(a.x + (b.x - a.x) * t, a.y + (b.y - a.y) * t)
}

/// `length` from a point, at `degrees` from straight down, forward (right) positive.
private func along(_ point: CGPoint, _ length: CGFloat, _ degrees: CGFloat) -> CGPoint {
    let angle = degrees * .pi / 180
    return P(point.x + length * sin(angle), point.y + length * cos(angle))
}

/// A vector turned by `degrees`: positive lifts a point behind the pivot.
private func turned(_ vector: CGVector, _ degrees: CGFloat) -> CGVector {
    let angle = degrees * .pi / 180
    return CGVector(dx: vector.dx * cos(angle) - vector.dy * sin(angle), dy: vector.dx * sin(angle) + vector.dy * cos(angle))
}

/// Where the joint between two bones sits (an elbow, a knee), the bones keeping their
/// lengths and the joint bending to the side `towards` points at.
private func joint(from a: CGPoint, to b: CGPoint, _ first: CGFloat, _ second: CGFloat, towards: CGVector) -> CGPoint {
    let dx = b.x - a.x, dy = b.y - a.y
    let span = max(hypot(dx, dy), 0.001)
    let distance = min(span, first + second - 0.01)
    let reach = (first * first - second * second + distance * distance) / (2 * distance)
    let out = sqrt(max(first * first - reach * reach, 0))
    let ux = dx / span, uy = dy / span
    let side: CGFloat = (uy * towards.dx - ux * towards.dy) >= 0 ? 1 : -1
    return P(a.x + reach * ux + side * out * uy, a.y + reach * uy - side * out * ux)
}

// MARK: - Drawing

/// The puppet at one `extent` of the move.
struct MoveDrawing: View {
    let move: DeskMove
    var extent: Double
    /// The body and the props, drawn at `inkOpacity`.
    var ink: Color
    var inkOpacity: Double = 0.4
    /// The part the move is about.
    var accent: Color

    /// The gap that separates one piece of the puppet from the piece behind it.
    private static let seam = StrokeStyle(lineWidth: 1.3, lineJoin: .round)

    var body: some View {
        Canvas { context, size in
            let side = min(size.width, size.height)
            context.translateBy(x: (size.width - side) / 2, y: (size.height - side) / 2)
            context.scaleBy(x: side / 100, y: side / 100)

            let shapes = MoveShapes(move, extent: extent)
            // The body in one layer, so its overlapping pieces don't darken each other
            context.opacity = inkOpacity
            context.drawLayer { layer in
                layer.stroke(shapes.props, with: .color(ink), style: StrokeStyle(lineWidth: 1.5, lineCap: .round))
                for part in shapes.parts where !part.accent { Self.draw(part.path, in: &layer, colour: ink) }
            }
            context.opacity = 1
            for part in shapes.parts where part.accent { Self.draw(part.path, in: &context, colour: accent) }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }

    /// Clears a seam around the piece, then fills it: each piece reads as its own, jointed
    /// to the next, the way a drawing puppet's do.
    private static func draw(_ path: Path, in context: inout GraphicsContext, colour: Color) {
        context.blendMode = .destinationOut
        context.stroke(path, with: .color(.black), style: seam)
        context.blendMode = .normal
        context.fill(path, with: .color(colour))
    }
}

/// The figure during a break, moving at the pace the move should be done. With Reduce
/// Motion it shows the two ends of the move, changing on the second like the ring.
struct MoveFigure: View {
    let move: DeskMove
    /// Seconds into the move, from the break's own clock.
    let elapsed: TimeInterval

    @Environment(\.palette) private var palette
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// When the move began, so the figure runs smoothly between the clock's seconds.
    @State private var began: Date?

    var body: some View {
        Group {
            if reduceMotion {
                drawing(extent: move.extent(at: elapsed) >= 0.5 ? 1 : 0)
            } else {
                TimelineView(.animation(minimumInterval: 1.0 / 30)) { timeline in
                    drawing(extent: move.extent(at: timeline.date.timeIntervalSince(began ?? timeline.date.addingTimeInterval(-elapsed))))
                }
            }
        }
        .onAppear { began = Date().addingTimeInterval(-elapsed) }
        .onChange(of: move) { _, _ in began = Date().addingTimeInterval(-elapsed) }
        .onChange(of: elapsed) { _, elapsed in
            // Follow the break's clock if the two drift apart (a preview jumping ahead)
            let expected = Date().addingTimeInterval(-elapsed)
            if abs(expected.timeIntervalSince(began ?? .distantPast)) > 1.5 { began = expected }
        }
    }

    private func drawing(extent: Double) -> some View {
        MoveDrawing(move: move, extent: extent, ink: palette.text ?? .primary, accent: palette.accent)
    }
}

/// The figure on a settings page: held in the position, and shown moving while pointed at.
struct MovePreview: View {
    let move: DeskMove

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var hoverBegan: Date?

    var body: some View {
        Group {
            if let hoverBegan, !reduceMotion {
                TimelineView(.animation(minimumInterval: 1.0 / 30)) { timeline in
                    drawing(extent: move.extent(at: timeline.date.timeIntervalSince(hoverBegan)
                        .truncatingRemainder(dividingBy: move.repSeconds)))
                }
            } else {
                drawing(extent: 1)
            }
        }
        .onHover { hoverBegan = $0 ? Date() : nil }
    }

    private func drawing(extent: Double) -> some View {
        MoveDrawing(move: move, extent: extent, ink: Theme.Page.ink, inkOpacity: 0.36, accent: Theme.onPage)
    }
}
