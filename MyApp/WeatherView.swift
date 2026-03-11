//
//  WeatherView.swift
//  MyApp
//
//  Created by 许珊宁 on 28.01.26.
//

import SwiftUI

struct WeatherView: View {
    @State private var seachCity: String = ""
    @State private var weatherResponse: String = ""
    var body: some View {
        VStack{
            HStack{
                TextField(text:$seachCity){
                    Text("enter your city name")
                }
                Button("search"){
                    weatherResponse = "Loading...."
                    Task{
                        let weather = try await
                        callService(cityName:
                        seachCity)
                        if let weather{
                            weatherResponse = "Current temp is\(weather.main.temp)"
                        }else{
                            
                        }
                    }
                }
            }
            .padding()
            Text(weatherResponse)
                .padding()
            Spacer()
        }
    }
    func callService(cityName: String) async throws ->
    Weather?{
        let urlString =
    "https://api.openweathermap.org/data/2.5/weather?"
        +
        "q=\(cityName)"
        +
        "&appid=596dd449885c410eff17e52d39e3599b"
        guard let url = URL(string: urlString)else{
            return nil
        }
        let (data,response) = try await URLSession.shared.data(from: url)
        let httpResponse = response as? HTTPURLResponse
        if httpResponse?.statusCode == 200
        {
            print("success")
            if !data.isEmpty{
                let result = try JSONDecoder()
                    .decode(Weather.self,from: data)
                return result
            }
        }else{
            return nil
        }
        return nil
    }
}

#Preview {
    WeatherView()
}
