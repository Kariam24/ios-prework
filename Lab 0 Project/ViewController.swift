//
//  ViewController.swift
//  Lab 0 Project
//
//  Created by Kariam Rodriguez on 8/27/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBOutlet weak var firstNameTextField: UITextField!
    
    @IBOutlet weak var lastNameTextField: UITextField!
    @IBOutlet weak var schoolNameTextField: UITextField!
    
    @IBOutlet weak var numberOfPetsLabel: UILabel!
    
    @IBOutlet weak var stepper: UIStepper!
    
    @IBOutlet weak var yearSegmentedControl: UISegmentedControl!
   
    @IBOutlet weak var morePetsSwitch: UISwitch!
    
    
    @IBAction func stepperDidChange(_ sender: UIStepper) {
        numberOfPetsLabel.text = "\(Int(sender.value))"
    }
    
    @IBAction func introduceSelfDidTap(_ sender: UIButton) {
        let semester = yearSegmentedControl.titleForSegment(
                at: yearSegmentedControl.selectedSegmentIndex
            )

            let introduction = """
            My name is \(firstNameTextField.text!) \(lastNameTextField.text!) and I attend \(schoolNameTextField.text!).
            I am currently in the \(semester!).
            I own \(numberOfPetsLabel.text!) pets.
            It is \(morePetsSwitch.isOn) that I want more pets.
            """

            let alertController = UIAlertController(
                title: "My Introduction",
                message: introduction,
                preferredStyle: .alert
            )

            let action = UIAlertAction(
                title: "Nice to meet you!",
                style: .default,
                handler: nil
            )

            alertController.addAction(action)

            present(alertController, animated: true, completion: nil)
        
    }
}

