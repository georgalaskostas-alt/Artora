import SwiftUI
struct BrandMark: View {
    var body: some View {
        Canvas { context, size in
            let scale = min(size.width,size.height)/1024
            var c = context
            c.translateBy(x:(size.width-1024*scale)/2,y:(size.height-1024*scale)/2)
            c.scaleBy(x:scale,y:scale)
            c.fill(Path(CGRect(x:0,y:0,width:1024,height:1024)),with:.color(Color(red:35/255,green:70/255,blue:56/255)))
            var p = Path()
            p.move(to:CGPoint(x:248,y:750)); p.addLine(to:CGPoint(x:512,y:235)); p.addLine(to:CGPoint(x:776,y:750))
            p.move(to:CGPoint(x:355,y:550)); p.addLine(to:CGPoint(x:669,y:550))
            c.stroke(p,with:.color(Color(red:245/255,green:242/255,blue:233/255)),style:StrokeStyle(lineWidth:54,lineCap:.round,lineJoin:.round))
            var tip = Path(); tip.move(to:CGPoint(x:512,y:235)); tip.addLine(to:CGPoint(x:544,y:298)); tip.addLine(to:CGPoint(x:480,y:298)); tip.closeSubpath()
            let gold = Color(red:197/255,green:166/255,blue:117/255)
            c.fill(tip,with:.color(gold))
            var line = Path(); line.move(to:CGPoint(x:285,y:805)); line.addQuadCurve(to:CGPoint(x:739,y:805),control:CGPoint(x:512,y:775))
            c.stroke(line,with:.color(gold),style:StrokeStyle(lineWidth:12,lineCap:.round))
        }.aspectRatio(1,contentMode:.fit).clipShape(RoundedRectangle(cornerRadius:24)).accessibilityHidden(true)
    }
}
