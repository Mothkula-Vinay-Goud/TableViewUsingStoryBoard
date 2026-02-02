//
//  RestictTextFieldVC.swift
//  AllTillNow
//
//  Created by Vinay Goud Mothkula on 2/1/26.
//

import UIKit

class RestictTextFieldVC: UIViewController {

    
    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var numberTF: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
//        nameTF.delegate = self
        numberTF.delegate = self
        numberTF.keyboardType = .numberPad
        
    }
    
    @IBAction func buttonTapped(_ sender: Any) {
        
//        if numberTF.text == "abcd" {
            
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyboard.instantiateViewController(withIdentifier: "MovieListVC") as! MovieListVC
            self.navigationController?.pushViewController(vc, animated: true)
//        }else{
//            showAlert(self, message: "Invalid Number")
//        }
    }
        func showAlert(_ viewController: UIViewController, message: String) {
            let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            viewController.present(alert, animated: true, completion: nil)
        }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension RestictTextFieldVC: UITextFieldDelegate {

    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.systemBlue.cgColor
        textField.layer.borderWidth = 1
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.gray.cgColor
        textField.layer.borderWidth = 1

        textField.text = textField.text?
            .trimmingCharacters(in: .whitespaces)
    }

    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {

        // Backspace
        if string.isEmpty && textField.text == "" { return false }
        if string.isEmpty { return true }

        // Allow only letters & space
        let allowedSet = CharacterSet.letters.union(.whitespaces)
        if string.rangeOfCharacter(from: allowedSet.inverted) != nil {
            return false
        }

        // No leading or double spaces
        let currentText = textField.text ?? ""
        if string == " " && (currentText.isEmpty || currentText.last == " ") {
            return false
        }

        return true
    }
}

