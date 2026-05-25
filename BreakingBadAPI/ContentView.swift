//
//  ContentView.swift
//  BreakingBadAPI
//
//  Created by Arjun Saseendran on 25/05/26.
//

import SwiftUI

struct Info: Codable {
    var char_id: Int
    var name: String
    var birthday: String
    var status: String
    var appearance: [Int]
    var portrayed: String
    
}

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
