import Foundation
enum SketchLighting {
    // Local contrast against neighborhood mean; integral image keeps work linear.
    static func mask(_ pixels:[UInt8], side:Int) -> SketchMask? {
        guard side >= 16, side <= 512, pixels.count == side*side else { return nil }
        let stride = side+1
        var sum = [Int](repeating:0,count:stride*stride)
        for y in 0..<side {
            var row = 0
            for x in 0..<side {
                row += Int(pixels[y*side+x])
                sum[(y+1)*stride+x+1] = sum[y*stride+x+1]+row
            }
        }
        var output = [UInt8](repeating:255,count:pixels.count)
        let radius = max(4,side/12)
        for y in 0..<side {
            for x in 0..<side {
                let l=max(0,x-radius), r=min(side,x+radius+1), t=max(0,y-radius), b=min(side,y+radius+1)
                let mean = (sum[b*stride+r]-sum[t*stride+r]-sum[b*stride+l]+sum[t*stride+l])/((r-l)*(b-t))
                let value = Int(pixels[y*side+x])
                if mean-value >= 22 && value < 225 { output[y*side+x] = 0 }
            }
        }
        return SketchMask(pixels:output,side:side)
    }
}
