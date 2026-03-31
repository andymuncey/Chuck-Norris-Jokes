//
//  ContentView.swift
//  Chuck Norris Jokes
//
//  Created by Andrew Muncey on 31/03/2026.
//

import SwiftUI

struct ContentView: View {
    
    var service = WebService()
    @State var joke: String = ""
    
    var body: some View {
        VStack {
            Button("Get joke"){
                Task {
                    joke = await service.fetchJoke()
                }
            }
            Text(joke)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
