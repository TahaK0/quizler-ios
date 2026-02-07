//
//  SecondViewController.swift
//  Quizzler-iOS13
//
//  Created by Taha Karakaş on 8.08.2023.
//  Copyright © 2023 The App Brewery. All rights reserved.
//

import UIKit

class SecondViewController: UIViewController {
    var score: String?
    @IBOutlet weak var scoreLabel1: UILabel!
    @IBOutlet weak var buttonPressed: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        if let receivedScore = score {
            
            scoreLabel1.text = "Skorunuz:\(receivedScore)"
        }
        // Do any additional setup after loading the view.
    }
    
    @IBAction func buttonPressed3(_ sender: UIButton) {
        buttonPressed.titleLabel?.font = UIFont.boldSystemFont(ofSize: 25)
        
        
        self.dismiss(animated: true)
        score = "0"
    }
        
        
    }

