//
//  Weather.swift
//  MyApp
//
//  Created by 许珊宁 on 28.01.26.
//

import Foundation

struct Weather: Decodable {
    let main:Main
}
struct Main: Decodable{
    let temp: Double
    let feels_like: Double
    let pressure: Double
}
