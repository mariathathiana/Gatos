//
//  ViewController.swift
//  Gatos
//
//  Created by Mananas on 2/12/25.
//

import UIKit

struct Cat: Codable {
    let id: String
    let url: String
    let width: Int
    let height: Int
}


class ViewController: UIViewController {

    @IBOutlet weak var urlTextField: UITextField!
    
    @IBOutlet weak var loadCatButton: UIButton!
    @IBOutlet weak var idTextField: UITextField!
    @IBOutlet weak var catImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    
        loadCatButton.frame.size = CGSize(width: 220, height: 80)
        loadCatButton.layer.cornerRadius = 0
        loadCatButton.layer.masksToBounds = true
        loadCat()
    }
    
    
    @IBAction func loadNewCat(_ sender: UIButton) {
        loadCat()
    }
    



    
    func loadCat() {
        let url = URL(string: "https://api.thecatapi.com/v1/images/search")!

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data else { return }

            do {
                let cats = try JSONDecoder().decode([Cat].self, from: data)
                let cat = cats[0]

                // Actualizamos UI
                DispatchQueue.main.async {
                    self.idTextField.text = cat.id
                    self.urlTextField.text = cat.url
                }

                // Cargamos la imagen
                if let imageURL = URL(string: cat.url) {
                    self.loadImage(from: imageURL)
                }

            } catch {
                print("Error decodificando JSON:", error)
            }
        }.resume()
    }


    func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self.catImageView.image = image
            }
        }.resume()
    }



}

