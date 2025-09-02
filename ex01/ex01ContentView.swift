//
//  ex01ContentView.swift
//  Module01
//
//  Created by Joseph Lu on 8/15/25.
//

import SwiftUI

struct ex01ContentView: View {
    @State private var searchField = ""
    @State private var savedSearchedText = ""
    @State private var selectedTab = 0
    
    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $selectedTab) {
                VStack {
                    Text("Currently")
                        .font(.largeTitle)
                        .padding()
//                    Spacer()
                    Text(savedSearchedText)
                        .font(.largeTitle)
                        .padding()
                }
                .tag(0)
                
                VStack {
                    Text("Today")
                        .font(.largeTitle)
                        .padding()
//                    Spacer()
                    Text(savedSearchedText)
                        .font(.largeTitle)
                        .padding()
                }
                .tag(1)
                
                VStack {
                    Text("Weekly")
                        .font(.largeTitle)
                        .padding()
//                    Spacer()
                    Text(savedSearchedText)
                        .font(.largeTitle)
                        .padding()
                }
                .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        }
        .navigationTitle("weather_app")
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color.blue, for: .navigationBar)
        .toolbarBackground(.visible, for: .bottomBar)
        .toolbarBackground(Color.blue, for: .bottomBar)
        .searchable(text: $searchField, prompt: "Search countries or cities")
        .onSubmit(of: .search) {
            savedSearchedText = searchField
            print("Search submitted: \(searchField)")
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: locateMe) {
                    Image(systemName: "globe")
                        .foregroundColor(.white)
                        .font(.system(size: 20))
                }
            }
            ToolbarItem(placement: .bottomBar) {
                HStack {
                    Button("Currently") {
                        selectedTab = 0
                    }
                    .font(.system(size: 25))
                    .foregroundColor(selectedTab == 0 ? .black : .white)
                    Spacer()
                    Button("Today") {
                        selectedTab = 1
                    }
                    .font(.system(size: 25))
                    .foregroundColor(selectedTab == 1 ? .black : .white)
                    Spacer()
                    Button("Weekly") {
                        selectedTab = 2
                    }
                    .font(.system(size: 25))
                    .foregroundColor(selectedTab == 2 ? .black : .white)
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
    private func locateMe() {
        savedSearchedText = "Geolocation"
        print("finding current location...")
    }
}

struct StrokeText: View {
    let text: String
    let width: CGFloat
    let color: Color

    var body: some View {
        ZStack{
            ZStack{
                Text(text).offset(x:  width, y:  width)
                Text(text).offset(x: -width, y: -width)
                Text(text).offset(x: -width, y:  width)
                Text(text).offset(x:  width, y: -width)
            }
            .foregroundColor(color)
            Text(text)
        }
    }
}


#Preview {
    NavigationView {
        ex01ContentView()
    }
}
