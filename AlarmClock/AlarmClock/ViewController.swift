//
//  ViewController.swift
//  AlarmClock
//
//  Created by 559 on 9/17/25.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet var lblCurrentTime: UILabel!
    @IBOutlet var lblPickerTime: UILabel!
    @IBOutlet var datePicker: UIDatePicker!
    
    let timeSelector : Selector = #selector(updateTime)
    let interval : TimeInterval = 1
    var alarmTime : String = ""
    
    private let formatter : DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ko_KR")
        f.timeZone = TimeZone.current
        f.dateFormat = "yyy-MM-dd HH:mm:ss EEE"
        return f
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        datePicker.preferredDatePickerStyle = .inline
        datePicker.datePickerMode = .dateAndTime
        
        let initial = formatter.string(from: datePicker.date)
        lblPickerTime.text = initial
        alarmTime = initial
        
        Timer.scheduledTimer(timeInterval: interval,
                             target: self,
                             selector: timeSelector,
                             userInfo: nil,
                             repeats: true)
    }
    
    @objc func updateTime(){
        let now = Date()
        let nowStirng = formatter.string(from: now)
        lblCurrentTime.text = nowStirng
        
        if nowStirng == alarmTime{
            self.view.backgroundColor = .red
        } else {
            self.view.backgroundColor = .white
        }
    }
    
    @IBAction func changeDatePicker(_ sender: UIDatePicker) {
        let selectedString = formatter.string(from: sender.date)
        lblPickerTime.text = selectedString
        alarmTime = selectedString
    }
}

