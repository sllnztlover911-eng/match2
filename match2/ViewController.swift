//
//  ViewController.swift
//  match2
//
//  Created by Асылхан Дильназ on 11.12.2025.
//

import UIKit

class ViewController: UIViewController {
    
    var images = ["1", "2", "3", "4", "5", "6", "7", "8", "1", "2", "3", "4", "5", "6", "7", "8"].shuffled()
    
    var state = [Int](repeating: 0, count: 16)
    
    //var winState = [[0, 8], [1, 9], [2, 10], [3, 11], [4,12], [5, 13], [6,14], [7,15]]
    
    var isActive = false
    
    var time = 0
    
    var timer: Timer?
    
    var secondsCount = 0
    
    var isTimerRunning = false
    
    var movesCount = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBOutlet var gameTimer: UILabel!
    
    
    @IBOutlet var moves: UILabel!
    
    
    
    
    
    @IBAction func game(_ sender: UIButton) {
        print(sender.tag)
        var winState = [Int]()
        

        
        if state[sender.tag - 1] != 0 || isActive {
            
            return
        }
        
        
        sender.setBackgroundImage(UIImage(named: images[sender.tag - 1]), for: .normal)
        
        sender.backgroundColor = UIColor.white
        
        state[sender.tag - 1] = 1
        
        movesCount += 1
        moves.text = String(movesCount)
        
        
        for (index, value) in state.enumerated() {
            if value == 1 {
                winState.append(index)
            }
        }
        
        if winState.count == 2 {
            isActive = true
            let one = winState[0]
            let two = winState[1]
            
            if images[one] == images[two]{
                state[one] = 2
                state[two] = 2
                isActive = false
            }
            if isActive {
                Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(clear), userInfo: nil, repeats: false)
            }
        }
        
        
        
        startTimer()
        isGameCopmlete()
        
    }
    
    @objc func clear() {
        for i in 0...15 {
            if state[i] == 1{
                state[i] = 0
                let button = view.viewWithTag(i + 1) as! UIButton
                button.setBackgroundImage(nil, for: .normal)
                button.backgroundColor = UIColor.systemPurple
            }
        }
        isActive = false
        
    }
    
    func actualClear() {
        for i in 0...15 {
            state[i] = 0
            let button = view.viewWithTag(i + 1) as! UIButton
            button.setBackgroundImage(nil, for: .normal)
            button.backgroundColor = UIColor.systemPurple
        }
    }
    
    func timeString(time: TimeInterval) -> String {
        let hour = Int(time) / 3600
        let minute = Int(time) / 60 % 60
        let second = Int(time) % 60
        
        // return formated string
        return String(format: "%02i:%02i:%02i", hour, minute, second)
    }
    
    @objc func countTime(){
        
        secondsCount += 1
        gameTimer.text = timeString(time: TimeInterval(secondsCount))
        
    }
    
    func startTimer(){
        if !isTimerRunning {
            isTimerRunning = true
            timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(countTime), userInfo: nil, repeats: true)
            
            
        }
    }
    
    func restart(){
        images = ["1", "2", "3", "4", "5", "6", "7", "8", "1", "2", "3", "4", "5", "6", "7", "8"].shuffled()
        
        actualClear()
        timer?.invalidate()
        timer = nil
        isTimerRunning = false
        movesCount = 0
        secondsCount = 0
        
    }
    
    func isGameCopmlete(){
        if state.allSatisfy({$0 == 2}){
            timer?.invalidate()
            let alert = UIAlertController(title: "Game is complete", message: "restart?", preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "ok", style: .default, handler: { UIAlertAction in
                self.restart()
            }))
            
            present(alert, animated: true)
        }
    }
    
    
    
    
    
}
