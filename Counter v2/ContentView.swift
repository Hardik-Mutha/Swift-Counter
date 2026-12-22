//
//  ContentView.swift
//  Counter v2
//
//  Created by Hardik on 17/12/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var count = 0
    
    var body: some View {
        ZStack{
            Color.black.ignoresSafeArea()
            
            VStack{
                VStack(spacing: 6){
                    Text("Make it Count.")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                    Text("A simple tally for everything.")
                        .font(.callout)
                        .bold()
                        .foregroundStyle(.gray)
                }
                .padding()
                VStack(spacing: 7){
                    Text("CURRENT COUNT")
                        .font(.callout)
                        .bold()
                        .foregroundStyle(.black)
                    Text("\(count)")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.black)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(red: 0x92 / 255.0, green: 0x9B / 255.0, blue: 0xC9 / 255.0))
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .circular))
                .padding()
                
                HStack{
                    Button{
                        count += 1
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 35))
                    }
                    .padding()
                    
                    Button{
                        if count > 0 {
                            count -= 1
                        }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.system(size: 35))
                    }
                    .padding()
                    .disabled(count <= 0)
                }
                .padding()
                Button{
                    count = 0
                } label: {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 20))
                }
                .disabled(count == 0)
            }
        }
    }
}

#Preview {
    ContentView()
}
