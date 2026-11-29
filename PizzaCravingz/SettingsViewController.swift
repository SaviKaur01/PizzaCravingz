//
//  SettingsViewController.swift
//  PizzaCravingz
//
//  Created by Savleen Kaur on 2026-11-28.
//


import UIKit

class SettingsViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet var tbName: UITextField!
    @IBOutlet var tbPhone: UITextField!
    @IBOutlet var tbEmail: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        tbName.delegate = self
        tbPhone.delegate = self
        tbEmail.delegate = self

        let defaults = UserDefaults.standard

        if let name = defaults.object(forKey: "lastName") as? String {
            tbName.text = name
        }

        if let phone = defaults.object(forKey: "lastPhone") as? String {
            tbPhone.text = phone
        }

        if let email = defaults.object(forKey: "lastEmail") as? String {
            tbEmail.text = email
        }
    }

    @IBAction func saveSettings(_ sender: UIButton) {

        let defaults = UserDefaults.standard

        defaults.set(tbName.text, forKey: "lastName")
        defaults.set(tbPhone.text, forKey: "lastPhone")
        defaults.set(tbEmail.text, forKey: "lastEmail")

        defaults.synchronize()

        view.endEditing(true)

        let alert = UIAlertController(
            title: "Settings",
            message: "Your information has been saved.",
            preferredStyle: .alert)

        alert.addAction(UIAlertAction(
            title: "OK",
            style: .default,
            handler: nil))

        present(alert, animated: true)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return textField.resignFirstResponder()
    }

    @IBAction func unwindToSettings(sender: UIStoryboardSegue) {

    }
}
