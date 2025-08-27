//
//  ContentView.swift
//  UITextView_Base
//
//  Created by Yuki Sasaki on 2025/08/27.
//

import UIKit
import SwiftUI

struct ContentView: View {
    @State private var fruits = ["りんご", "みかん", "バナナ"]

    var body: some View {
        ListViewControllerWrapper(items: fruits)
            //.frame(height: 400) // UITableView は高さが必要
            //.padding()
    }
}


//UITableView

struct ListViewControllerWrapper: UIViewControllerRepresentable {

    var items: [String]

    func makeUIViewController(context: Context) -> UINavigationController {
        let listVC = ListViewController()
        listVC.items = items
        let nav = UINavigationController(rootViewController: listVC)
        return nav
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
        if let listVC = uiViewController.viewControllers.first as? ListViewController {
            listVC.items = items
            listVC.tableView.reloadData()
        }
    }
}

class ListViewController: UITableViewController {

    var items = ["りんご", "みかん", "バナナ"]

    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "フルーツ一覧"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    // MARK: - UITableViewDataSource

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = items[indexPath.row]
        return cell
    }

    // MARK: - UITableViewDelegate

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        // 遷移先のViewControllerを作成
        let detailVC = DetailViewController()
        detailVC.itemName = items[indexPath.row] // データを渡す

        // プッシュ遷移
        self.navigationController?.pushViewController(detailVC, animated: true)
    }
}

//UITextView

struct TextViewWrapper: UIViewRepresentable {
    @Binding var text: String  // SwiftUI と連携するテキスト

    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.font = UIFont.systemFont(ofSize: 18)
        textView.delegate = context.coordinator  // Delegate を設定
        textView.isEditable = true
        
        DispatchQueue.main.async {
            textView.becomeFirstResponder()
        }
        
        return textView
    }

    func updateUIView(_ uiView: UITextView, context: Context) {
        uiView.text = text
    }

    // Coordinator を使って UITextViewDelegate を扱える
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UITextViewDelegate {
        var parent: TextViewWrapper

        init(_ parent: TextViewWrapper) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
        }
    }
}


class DetailViewController: UIViewController {

    var itemName: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        self.title = itemName

        // ラベルで表示
        let label = UILabel()
        label.text = "選択したアイテム: \(itemName ?? "")"
        label.textAlignment = .center
        label.frame = view.bounds
        view.addSubview(label)
    }
}

