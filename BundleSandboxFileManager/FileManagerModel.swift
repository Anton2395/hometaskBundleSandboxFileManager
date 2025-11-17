//
//  FileManagerModel.swift
//  BundleSandboxFileManager
//
//  Created by Toha Shilin on 17.11.25.
//
import UIKit

final class FileManagerModel {
    let path: String = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first ?? ""
    var items: [String] {
        return (try? FileManager.default.contentsOfDirectory(atPath: path)) ?? []
    }
    
    func del(index: Int) {
        let pathForDelete = path + "/" + items[index]
        try? FileManager.default.removeItem(atPath: pathForDelete)
    }
    
    func addImage(image: UIImage, title: String) {
        if #available(iOS 16.0, *) {
            let url = URL(filePath: path + "/" + title + ".png")
            try? image.pngData()?.write(to: url)
        } else {
            // Fallback on earlier versions
        }
    }
}
