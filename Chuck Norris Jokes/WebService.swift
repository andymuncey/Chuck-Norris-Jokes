//
//  WebService.swift
//  Chuck Norris Jokes
//
//  Created by Andrew Muncey on 31/03/2026.
//


import Foundation

class WebService {

    let url = URL(string: "https://api.chucknorris.io/jokes/random")!

    func fetchJoke() async -> String {
        let request = URLRequest(url: url)
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse,
                  (200..<300).contains(httpResponse.statusCode) else {
                print("Error in response from \(request.url?.host() ?? "Unknown host")")
                return ""
            }
            let joke = try JSONDecoder().decode(Joke.self, from: data)
            return joke.content
        }
        catch {
            return ""
        }
    }
}


//struct Joke: Decodable {
//    let icon_url : String
//    let id: String
//    let url: String
//    let value: String
//}

struct Joke: Decodable {
    let iconUrl: String
    let id: String
    let url: String
    let content: String
    
    enum CodingKeys: String, CodingKey {
        case iconUrl = "icon_url"
        case id
        case url
        case content = "value"
    }
}
