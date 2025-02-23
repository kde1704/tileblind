import SwiftUI
import AVFoundation

class AudioPlayer {
    let soundManager: SoundManager = SoundManager()

    func onRightAnswer() {
        soundManager.playSoundEffect(filename: "rightanswer")
    }
    
    func onTileSelect() {
        soundManager.playSoundEffect(filename: "tileselect")
    }
    
    func onTileDeselect() {
        soundManager.playSoundEffect(filename: "tiledeselect")
    }
}

class SoundManager: NSObject, AVAudioPlayerDelegate {
    private var players: [AVAudioPlayer] = []

    func playSoundEffect(filename: String) {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "mp3") else {
            print("Error: Sound file \(filename).mp3 not found")
            return
        }
        
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.delegate = self
            player.prepareToPlay()
            player.play()
            players.append(player)
        } catch {
            print("Error: \(error.localizedDescription)")
        }
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        if let index = players.firstIndex(where: { $0 === player }) {
            players.remove(at: index)
        }
    }
}
