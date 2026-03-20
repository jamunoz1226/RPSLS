//
//  ViewController.swift
//  RPSLS
//
//  Created by Jorge Munoz on 10/27/23.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate {
    //Properties
    //RPSLS
    @IBOutlet weak var MainLabel: UILabel!
    //User input
    @IBOutlet weak var UserInput: UITextField!
    //Action button
    @IBOutlet weak var RPSLSimage: UIImageView!
    //Winner or loser
    @IBOutlet weak var outPut: UILabel!
    
    
    //Methods
     override func viewDidLoad() {
         super.viewDidLoad()
         
         // Setup to dismiss keyboard
         UserInput.delegate = self
         let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
         view.addGestureRecognizer(tapGesture)
         
         //insert pictures
         if let image = UIImage(named: "Shoot"){
             RPSLSimage.image = image
         }
         
         NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
         NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
     }
    
    deinit {
         NotificationCenter.default.removeObserver(self)
     }
    
    @IBAction func shootButtonPressed(_ sender: Any) {
            
        if let player = UserInput.text, !player.isEmpty {
            
            let choices = ["rock", "paper", "scissor", "lizard", "spock"]
            let opponent = choices.randomElement() ?? "Error"
            let result: String
            var finalResult: String
            
            if player == opponent {
                result = "It's a TIE!"
            } else if (player == "rock" && ["scissor", "lizard"].contains(opponent)) ||
                        (player == "paper" && ["rock", "spock"].contains(opponent)) ||
                        (player == "scissor" && ["paper", "lizard"].contains(opponent)) ||
                        (player == "lizard" && ["spock", "paper"].contains(opponent)) ||
                        (player == "spock" && ["scissor", "rock"].contains(opponent)) {
                result = "You WIN!"
            } else {
                result = "You LOST!"
            }
            
            finalResult = "You chose: \(player). Opponent chose: \(opponent). \n \(result)"
            
            outPut.text = finalResult
            UserInput.text = ""
        }
    }
    
    // Function to move view when keyboard appears
    @objc func keyboardWillShow(notification: NSNotification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            if self.view.frame.origin.y == 0 {
                self.view.frame.origin.y -= keyboardSize.height
            }
        }
    }

    // Function to move view back when keyboard disappears
    @objc func keyboardWillHide(notification: NSNotification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }


        // Additional methods for your class...
        @objc func dismissKeyboard() {
               view.endEditing(true)
           }
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
               textField.resignFirstResponder()
               return true
           }
}
