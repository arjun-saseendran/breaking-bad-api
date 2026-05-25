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
    @State private var infos = [Info]()
    var body: some View {
        NavigationView{
            List(infos, id: \.char_id){ info in
                VStack(alignment: .leading){
                    Text("Name: \(info.name)")
                    Text("Appearance : \(info.appearance.count)")
                    Text("Nickname: \(info.birthday)")
                }
                
            }.task {
                await fetchData()
            }
        }
    }
    
    func fetchData() async {
        guard let url = URL(string: "https://www.breakingbadapi.com/api/characters") else {
            print("url doesn't exists")
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let decodedResponse = try?
                JSONDecoder().decode([Info].self, from: data){
                infos =  decodedResponse
            }
            
            
        } catch {
            print("failed to fetch data")
        }
    }
    
}

#Preview {
    ContentView()
}
