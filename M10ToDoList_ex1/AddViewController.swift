

import UIKit

class AddViewController: UIViewController {
    
    @IBOutlet weak var inputField: UITextField!
    
    @IBAction func cancel(_ sender: Any) {
        dismiss(animated: true)
    }
    
    @IBAction func save(_ sender: Any) {
        guard let text = inputField.text else{
            return
        }
        let center = NotificationCenter.default
        center.post(name: .toDoDidInsert, object: nil, userInfo: [Key.todo: text])
        dismiss(animated: true)
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
}

extension NSNotification.Name{
    static let toDoDidInsert = NSNotification.Name("toDoDidInsert")
}
