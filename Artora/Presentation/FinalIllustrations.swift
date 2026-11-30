import SwiftUI
enum FinalIllustrations {
 static func draw(_ source: String) -> Path {
  let tokens = source.split(separator: " ").map(String.init)
  var i = 0
  var p = Path()
  while i < tokens.count {
   let op = tokens[i]; i += 1
   let count: Int
   switch op { case "M","L": count = 2; case "Q","E": count = 4; case "C": count = 6; case "Z": count = 0; default: return Path() }
   guard i + count <= tokens.count else { return Path() }
   let v = tokens[i..<(i+count)].compactMap { Double($0).map { CGFloat($0) } }
   guard v.count == count else { return Path() }; i += count
   switch op {
   case "M": p.move(to: CGPoint(x:v[0],y:v[1]))
   case "L": p.addLine(to: CGPoint(x:v[0],y:v[1]))
   case "Q": p.addQuadCurve(to: CGPoint(x:v[2],y:v[3]),control:CGPoint(x:v[0],y:v[1]))
   case "C": p.addCurve(to:CGPoint(x:v[4],y:v[5]),control1:CGPoint(x:v[0],y:v[1]),control2:CGPoint(x:v[2],y:v[3]))
   case "E": p.addEllipse(in:CGRect(x:v[0],y:v[1],width:v[2],height:v[3]))
   case "Z": p.closeSubpath()
   default: break
   }
  }
  return p
 }
 static func paths(for id:String)->[Path] {
 switch id {
 case "apple": return [
 draw("E 48 53 144 142 M 120 44 L 120 205"),
 draw("M 120 68 C 83 39 48 57 43 101 C 37 143 63 187 88 196 Q 105 205 120 194 Q 140 207 159 194 C 191 174 207 132 198 96 C 189 54 151 47 120 68 Z"),
 draw("M 117 67 Q 110 43 125 23 L 132 26 Q 122 45 124 66 M 96 65 Q 120 82 145 65"),
 draw("M 128 39 Q 155 9 188 23 Q 168 58 128 39 Z M 130 39 L 178 25 M 146 34 L 153 23 M 155 32 L 167 40"),
 draw("M 174 100 Q 189 129 172 154 M 169 118 Q 181 145 157 174 M 159 140 Q 166 166 142 184 M 145 157 Q 145 181 127 188 M 129 174 Q 119 188 105 188"),
 draw("M 84 207 Q 128 215 174 207 M 101 210 Q 151 220 205 209 M 117 214 Q 163 225 220 213")
 ]
case "flower": return [draw("E 100 65 40 40"),draw("M 100 70 Q 60 5 120 15 Q 180 5 140 70 Q 210 35 205 95 Q 205 145 140 105 Q 170 175 120 155 Q 70 175 100 105 Q 25 145 35 95 Q 35 35 100 70"),draw("M 120 155 L 120 225 M 120 195 Q 65 150 55 180 Q 85 210 120 195 M 120 210 Q 170 165 185 190 Q 150 225 120 210")]
case "mushroom": return [draw("M 35 115 Q 120 -30 205 115 Q 120 145 35 115 Z"),draw("M 100 128 L 85 205 Q 120 220 155 205 L 140 128"),draw("E 80 75 20 15 E 125 45 25 18 E 150 90 18 12")]
case "owl": return [draw("M 65 65 L 65 30 L 100 50 Q 120 40 140 50 L 175 30 L 175 65 C 225 190 165 215 120 215 C 75 215 15 190 65 65 Z"),draw("E 75 70 42 42 E 123 70 42 42 E 90 85 12 12 E 138 85 12 12 M 110 120 L 130 120 L 120 137 Z"),draw("M 65 120 Q 100 150 75 190 M 175 120 Q 140 150 165 190 M 100 150 Q 110 165 120 150 Q 130 165 140 150 M 105 180 Q 120 195 135 180")]
case "rabbit": return [draw("E 65 65 85 80 E 90 135 100 80"),draw("M 80 70 Q 45 5 75 10 Q 105 15 105 65 M 115 65 Q 115 0 145 15 Q 165 35 140 75"),draw("E 80 90 10 10 M 65 115 L 75 120 L 65 125 E 180 155 30 30 M 95 205 L 65 215 L 125 215")]
case "turtle": return [draw("E 55 65 130 100"),draw("E 180 85 45 35 M 75 145 L 50 185 L 85 185 L 100 160 M 145 160 L 160 185 L 195 185 L 175 145 M 55 115 L 25 130 L 55 140"),draw("M 120 85 L 145 105 L 135 140 L 105 140 L 95 105 Z M 120 85 L 120 65 M 145 105 L 180 95 M 135 140 L 150 160 M 105 140 L 90 160 M 95 105 L 60 95 E 205 95 5 5")]
case "bottle": return [draw("M 100 25 L 140 25 L 140 65 Q 175 80 175 110 M 100 25 L 100 65 Q 65 80 65 110"),draw("M 65 110 L 65 210 Q 120 225 175 210 L 175 110"),draw("M 65 130 L 175 130 M 65 180 L 175 180 M 100 40 L 140 40")]
case "lamp": return [draw("E 45 195 110 25 M 100 195 L 100 130 L 155 65"),draw("M 145 45 L 175 40 L 215 100 L 145 115 Z"),draw("M 165 110 Q 185 140 195 105 E 90 120 20 20")]
case "bicycle": return [draw("E 15 125 80 80 E 145 125 80 80"),draw("M 55 165 L 95 95 L 125 165 L 55 165 M 95 95 L 160 95 L 125 165 L 185 165 L 160 95"),draw("M 160 95 L 150 65 L 175 60 M 95 95 L 85 75 L 65 75 L 100 75 E 117 157 16 16 M 125 165 L 140 180 L 155 180")]
case "cone": return [draw("E 45 170 150 40"),draw("M 45 190 L 120 25 L 195 190"),draw("M 132 75 L 148 105 M 135 100 L 160 145 M 138 125 L 172 175 M 140 150 L 160 195")]
case "crosshatch": return [draw("M 15 90 L 75 90 L 75 150 L 15 150 Z M 90 90 L 150 90 L 150 150 L 90 150 Z M 165 90 L 225 90 L 225 150 L 165 150 Z"),draw("M 20 145 L 70 95 M 35 145 L 70 110 M 95 145 L 145 95 M 110 145 L 145 110 M 95 130 L 130 95 M 170 145 L 220 95 M 185 145 L 220 110 M 170 130 L 205 95"),draw("M 95 95 L 145 145 M 170 95 L 220 145 M 185 95 L 220 130 M 170 110 L 205 145 M 170 125 L 190 145")]
case "two-point": return [draw("M 10 80 L 230 80 M 120 45 L 120 195"),draw("M 120 45 L 45 69 M 120 45 L 195 69 M 120 195 L 45 117 M 120 195 L 195 117"),draw("M 45 69 L 45 117 M 195 69 L 195 117")]
case "ear": return [draw("M 85 190 C 45 160 45 45 110 30 C 190 15 205 100 155 145 Q 145 210 110 215 Q 90 215 85 190 Z"),draw("M 95 165 C 65 120 75 50 125 50 Q 175 55 160 100"),draw("M 105 175 Q 140 165 125 135 Q 90 120 120 95 Q 150 85 145 120")]
case "profile": return [draw("M 155 60 C 145 5 50 10 45 85 Q 35 140 80 170 L 80 220"),draw("M 155 60 L 155 90 L 180 120 L 155 125 L 160 140 L 150 145 L 160 155 Q 160 180 125 180 L 130 220"),draw("M 135 95 L 150 100 L 135 105 E 85 95 25 45")]
case "lighthouse": return [draw("M 75 215 L 95 65 L 145 65 L 165 215 Z"),draw("M 85 65 L 85 35 L 155 35 L 155 65 M 75 35 L 120 10 L 165 35 Z M 120 35 L 120 65"),draw("M 90 105 L 150 105 M 85 145 L 155 145 M 105 215 L 105 180 L 135 180 L 135 215")]
case "stairs": return [draw("M 30 200 L 65 200 L 65 165 L 100 165 L 100 130 L 135 130 L 135 95 L 170 95 L 170 60"),draw("M 80 180 L 115 180 L 115 145 L 150 145 L 150 110 L 185 110 L 185 75 L 220 75 L 220 40"),draw("M 30 200 L 80 180 M 65 200 L 115 180 M 65 165 L 115 145 M 100 165 L 150 145 M 100 130 L 150 110 M 135 130 L 185 110 M 135 95 L 185 75 M 170 95 L 220 75 M 170 60 L 220 40")]
case "desert": return [draw("M 10 115 Q 75 25 145 100 Q 185 140 230 75"),draw("M 10 175 Q 90 80 165 155 Q 200 185 230 150 M 10 220 Q 125 135 230 220"),draw("M 35 175 Q 65 150 85 155 M 140 200 Q 170 185 195 195 E 175 20 35 35")]
case "forest": return [draw("M 35 230 Q 145 150 110 100 M 205 230 Q 155 150 125 100"),draw("M 25 190 L 25 30 M 45 175 L 45 30 M 190 175 L 190 20 M 215 195 L 215 20 M 75 140 L 75 55 M 155 140 L 155 55"),draw("M 25 85 L 5 60 M 45 75 L 70 45 M 190 80 L 165 45 M 215 65 L 235 40 M 10 210 L 20 195 M 225 220 L 235 205")]
 default: return []
 }
 }
}
