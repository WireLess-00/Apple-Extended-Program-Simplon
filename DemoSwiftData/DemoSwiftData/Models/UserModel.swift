//
//  UserModel.swift
//  DemoSwiftData
//
//  Created by Apprenant 88 on 30/11/2026.
//
import Foundation
import SwiftData

@Model
// @Model transforme une class Swift en modèle persistant géré par SwiftData, Rend la class identitfiable 
final class UserModel {
    var firstname: String
    var lastname: String
    var age: Int
    var isFavorite: Bool

    init(firstname: String, lastname: String, age: Int, isFavorite: Bool = false) {
        self.firstname = firstname
        self.lastname = lastname
        self.age = age
        self.isFavorite = isFavorite
    }
}
