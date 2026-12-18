//
//  AboutMe.swift
//  stoobit.com
//
//  Created by Till Brügmann on 03.08.25.
//

import Ignite
import Foundation

struct AboutMe: StaticPage {
    var title = "About Me"

    var body: some HTML {
        VStack(alignment: .leading, spacing: 40) {
            VStack(alignment: .center) {
                Image("/assets/memoji.png", description: "Me as a Memoji.")
                    .frame(width: .px(230), height: .px(230))
                
                VStack(alignment: .center) {
                    Text("Till Brügmann")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Software Developer & Student")
                        .foregroundStyle(Color.gray)
                }
            }
            .frame(width: .percent(100%))
            
            VStack(alignment: .leading, spacing: 35) {
                Span {
                    """
                    Hi, I’m Till. I’m \(age) years old and live in Munich, Germany. I study Media Informatics at LMU Munich and work as a working student in software development at 
                    """
                    Link("CHECK24", target: "https://www.check24.de/")
                        .target(.blank)
                    """
                    .
                    <br/>
                    <br/>
                    Over the past years, I’ve built several apps, some of which are now live on the App Store and used by users all over the world.
                    <br/>
                    Curious? You can check out a selection of my work 
                    """
                    Link("here", target: "/projects/")
                    """
                    .
                    """
                    """
                    <br/>
                    <br/>
                    I’m always open to new collaborations.
                    """
                }
                
                ForEach(elements) { element in
                    VStack(alignment: .leading, spacing: 10) {
                        Text(element.title)
                            .fontWeight(.bold)
                        List(element.items) { item in
                            item
                        }
                    }
                }
            }
        }
        .frame(width: .percent(100%))
        .padding(40)
    }
    
    var elements: [ListElement] = [
        ListElement(
            title: "Highlights",
            items: [
                Span("Dr. Hans Riegel Subject Award"),
                Span("CHECK24 Student Scholarship Participant"),
                Span("Swift Student Challenge 2024 Winner")
            ]
        ),
        ListElement(
            title: "Technical Skills",
            items: [
                Span("iOS Development: Swift, Objective-C, SwiftUI, UIKit"),
                Span("Backend Development: Go, Java"),
                Span {
                    Link("Machine Learning", target: "../W-Seminararbeit%20Neuronale%20Netze.pdf")
                        .target(.blank)
                }
            ]
        ),
    ]
    
    var age: Int {
        let calendar = Calendar.current
        let now = Date()

        let dateComponents = DateComponents(year: 2007, month: 7, day: 30)
        guard let pastDate = calendar.date(from: dateComponents),
              let years = calendar.dateComponents(
                [.year], from: pastDate, to: now
              ).year else { return -1 }
        
        return years
    }
}

struct ListElement {
    var title: String
    var items: [Span]
}
