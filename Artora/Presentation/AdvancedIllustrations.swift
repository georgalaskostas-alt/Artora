import SwiftUI
enum AdvancedIllustrations {
 static func paths(for id: String) -> [Path] {
 func lines(_ groups: [[CGFloat]]) -> Path { Path { p in for g in groups { p.addLines(stride(from:0,to:g.count,by:2).map { CGPoint(x:g[$0],y:g[$0+1]) }) } } }
 func oval(_ x:CGFloat,_ y:CGFloat,_ w:CGFloat,_ h:CGFloat)->Path { Path(ellipseIn:CGRect(x:x,y:y,width:w,height:h)) }
 func curve(_ x:CGFloat,_ y:CGFloat,_ a:CGFloat,_ b:CGFloat,_ c:CGFloat,_ d:CGFloat)->Path { Path { p in p.move(to:CGPoint(x:x,y:y)); p.addQuadCurve(to:CGPoint(x:a,y:b),control:CGPoint(x:c,y:d)) } }
 switch id {
case "sphere-shading": return [oval(40,40,160,160),curve(145,43,145,197,75,120),Path { p in for i in 0..<7 { let y = CGFloat(75+i*15); p.move(to: CGPoint(x:145,y:y)); p.addQuadCurve(to:CGPoint(x:180,y:y+8),control:CGPoint(x:160,y:y+12)) } },oval(115,204,105,15)]
case "portrait": return [oval(55,20,130,195),lines([[120,20,120,215],[55,117,185,117]]),Path { p in p.addEllipse(in:CGRect(x:75,y:110,width:30,height:14)); p.addEllipse(in:CGRect(x:135,y:110,width:30,height:14)); p.addPath(lines([[120,120,110,155,128,155]])) },Path { p in p.addPath(curve(95,177,145,177,120,190)); p.addEllipse(in:CGRect(x:43,y:115,width:12,height:40)); p.addEllipse(in:CGRect(x:185,y:115,width:12,height:40)) }]
case "eye-study": return [curve(30,120,210,120,120,25),curve(30,120,210,120,120,190),Path { p in p.addEllipse(in:CGRect(x:91,y:90,width:58,height:58)); p.addEllipse(in:CGRect(x:110,y:109,width:20,height:20)) },Path { p in p.addPath(curve(45,95,195,95,120,20)); p.addPath(lines([[45,106,35,94],[65,90,58,77],[175,90,182,77],[195,106,205,94]])) }]
case "cylinder": return [oval(60,35,120,45),Path { p in p.addPath(lines([[60,57,60,180],[180,57,180,180]])); p.addPath(curve(60,180,180,180,120,225)) },Path { p in for i in 0..<6 { let x = CGFloat(145+i*5); p.move(to:CGPoint(x:x,y:78)); p.addLine(to:CGPoint(x:x,y:185)) } }]
case "archway": return [lines([[80,210,80,105],[160,210,160,105]]),curve(80,105,160,105,120,20),Path { p in p.addPath(lines([[45,210,45,105],[195,210,195,105]])); p.addPath(curve(45,105,195,105,120,-45)) },lines([[45,140,80,140],[45,175,80,175],[160,140,195,140],[160,175,195,175],[120,30,120,63],[65,55,90,80],[175,55,150,80]])]
case "lake": return [lines([[15,125,225,125]]),lines([[15,125,65,55,105,125,150,35,225,125]]),lines([[40,145,85,145],[55,160,75,160],[125,145,180,145],[135,165,170,165],[145,185,160,185]]),lines([[25,225,15,175],[25,225,35,165],[25,225,50,185],[210,225,195,180],[210,225,220,165]])]
 default: return SpecialtyIllustrations.paths(for: id)
 }
 }
}
