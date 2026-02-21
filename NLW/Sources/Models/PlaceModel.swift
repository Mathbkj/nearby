//
//  PlaceModel.swift
//  NLW
//
//  Created by Matheus on 20/02/2026.
//
struct Place:Decodable {
    let imageName: String
    let title: String
    let coupons:Int
    let latitude: Double
    let longitude: Double
    let cover: String
    let description: String
}
