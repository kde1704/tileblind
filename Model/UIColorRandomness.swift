import UIKit

extension UIColor {
    func noise(deviate: CGFloat) -> UIColor {
        var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0, alpha: CGFloat = 0
        
        guard self.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else {
            return self
        }
        
        let noisyRed   = min(max(red + CGFloat.random(in: -deviate...deviate), 0), 1)
        let noisyGreen = min(max(green + CGFloat.random(in: -deviate...deviate), 0), 1)
        let noisyBlue  = min(max(blue + CGFloat.random(in: -deviate...deviate), 0), 1)
        
        return UIColor(red: noisyRed, green: noisyGreen, blue: noisyBlue, alpha: alpha)
    }
}
