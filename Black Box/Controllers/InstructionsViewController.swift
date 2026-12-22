import UIKit
import WebKit

class InstructionsViewController: UIViewController {

    @IBOutlet weak var webView: WKWebView!

    override func viewDidLoad() {
        let bundle = Bundle.main
        let filePath = bundle.path(forResource: "README", ofType: "md")
        let inputText = try? String(contentsOfFile: filePath!, encoding: String.Encoding.utf8)
        var markdown = Markdown()
        let outputHtml: String = markdown.transform(inputText!)
        // Without a viewport, WKWebView lays the page out at desktop width and shrinks the text.
        let viewport = "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">"
        webView.loadHTMLString(viewport + outputHtml, baseURL: URL(fileURLWithPath: bundle.bundlePath))
    }

    @IBAction func dismiss(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }

}
