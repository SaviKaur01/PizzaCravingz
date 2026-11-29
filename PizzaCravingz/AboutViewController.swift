//
//  AboutViewController.swift
//  PizzaCravingz
//
//  Created by Savleen Kaur on 2026-11-28.
//


import UIKit
import WebKit

class AboutViewController: UIViewController, WKNavigationDelegate {

    @IBOutlet var myWebView: WKWebView!
    @IBOutlet var activity: UIActivityIndicatorView!

    override func viewDidLoad() {
        super.viewDidLoad()

        myWebView.navigationDelegate = self

        activity.startAnimating()

        let urlAddress = URL(string: "https://en.wikipedia.org/wiki/Pizza")!
        let url = URLRequest(url: urlAddress)

        myWebView.load(url)
    }

    func webView(_ webView: WKWebView,
                 didStartProvisionalNavigation navigation: WKNavigation!) {

        activity.isHidden = false
        activity.startAnimating()
    }

    func webView(_ webView: WKWebView,
                 didFinish navigation: WKNavigation!) {

        activity.stopAnimating()
        activity.isHidden = true
    }
}

