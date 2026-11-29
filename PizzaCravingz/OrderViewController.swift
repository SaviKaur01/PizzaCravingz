//
//  OrderViewController.swift
//  PizzaCravingz
//
//  Created by Savleen Kaur on 2026-11-28.
//


import UIKit

class OrderViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet var pizzaSize: UISegmentedControl!

    @IBOutlet var swPepperoni: UISwitch!
    @IBOutlet var swChicken: UISwitch!
    @IBOutlet var swBacon: UISwitch!

    @IBOutlet var swMushrooms: UISwitch!
    @IBOutlet var swGreenPeppers: UISwitch!
    @IBOutlet var swOlives: UISwitch!

    @IBOutlet var deliveryDate: UIDatePicker!
    @IBOutlet var tbAddress: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        tbAddress.delegate = self
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return textField.resignFirstResponder()
    }

    @IBAction func submitOrder(_ sender: UIButton) {

        let size = pizzaSize.titleForSegment(
            at: pizzaSize.selectedSegmentIndex) ?? ""

        let address = tbAddress.text ?? ""

        let message = "Thank you, a \(size) pizza will be delivered to \(address) shortly!"

        let alert = UIAlertController(
            title: "Order Confirmation",
            message: message,
            preferredStyle: .alert)

        alert.addAction(UIAlertAction(
            title: "OK",
            style: .default,
            handler: nil))

        self.present(alert, animated: true)
    }
}

