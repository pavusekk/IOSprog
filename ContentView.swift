//
//  ContentView.swift
//  zadaca1
//
//  Created by Swift Developer on 07.04.2026..
//

import SwiftUI

struct ArticleCategory {
    var category: String
    var subcategory: String?
    var color: Color
}

struct Article {
    var title: String
    var description: String
    var content: String
    var image: String
    var date: Date
    var author = "Unknown"
    var category: ArticleCategory
    var grade_list: [Int] = []
    var common_grade: Double {
        if grade_list.isEmpty { return 0 }
        else {
            return Double(grade_list.reduce(0, +)) / Double(grade_list.count)
        }
    }
}

struct ContentView: View {
    
    var article1: Article {
        Article(title: "Šokantno! Vanzemaljci u Zagrebu!", description: "Vanzemaljci sletjeli u Dubravu", content: "Detaljan opis događaja...", image: "https://picsum.photos/300", date: Date(), category: ArticleCategory(category: "Space", subcategory: "Aliens", color: .green))
    }
    
    var article2: Article {
        Article(title: "Nogometna senzacija!", description: "Autsajder pobijedio favorita", content: "Neočekivani rezultat utakmice...", image: "https://picsum.photos/301", date: Date(), category: ArticleCategory(category: "Sport", subcategory: "Football", color: .blue))
    }
    
    var article3: Article {
        Article(title: "Nova AI revolucija", description: "Tehnologija mijenja svakodnevicu", content: "Umjetna inteligencija napreduje...", image: "https://picsum.photos/302", date: Date(), category: ArticleCategory(category: "Tech", subcategory: "AI", color: .gray))
    }
    
    var article4: Article {
        Article(title: "Zdrav život u 2026.", description: "Savjeti za bolju svakodnevicu", content: "Kako poboljšati kvalitetu života...", image: "https://picsum.photos/303", date: Date(), category: ArticleCategory(category: "Lifestyle", subcategory: "Health", color: .pink))
    }
    
    var article5: Article {
        Article(title: "Putovanje na Mars", description: "Prvi turisti uskoro kreću", content: "Svemirski turizam postaje stvarnost...", image: "https://picsum.photos/304", date: Date(), category: ArticleCategory(category: "Space", subcategory: "Mars", color: .green))
    }
    
    var article6: Article {
        Article(title: "Startup iz Hrvatske osvaja svijet", description: "Nova aplikacija postala viralna", content: "Priča o uspjehu domaće tvrtke...", image: "https://picsum.photos/305", date: Date(), category: ArticleCategory(category: "Tech", subcategory: "Startup", color: .gray))
    }
    
    var article7: Article {
        Article(title: "Veliki koncert u Zagrebu", description: "Tisuće ljudi na glavnom trgu", content: "Spektakularna atmosfera...", image: "https://picsum.photos/306", date: Date(), category: ArticleCategory(category: "Lifestyle", subcategory: "Music", color: .pink))
    }
    
    var article8: Article {
        Article(title: "Teniski turnir iznenađenja", description: "Mladi igrač osvojio naslov", content: "Nevjerojatan uspjeh...", image: "https://picsum.photos/307", date: Date(), category: ArticleCategory(category: "Sport", subcategory: "Tennis", color: .blue))
    }
    
    var article9: Article {
        Article(title: "Otkriven novi planet", description: "Znanstvenici u čudu", content: "Novo otkriće u svemiru...", image: "https://picsum.photos/308", date: Date(), category: ArticleCategory(category: "Space", subcategory: "Planets", color: .green))
    }
    
    var article10: Article {
        Article(title: "Moda proljeće 2026", description: "Trendovi koji dominiraju", content: "Što nositi ove sezone...", image: "https://picsum.photos/309", date: Date(), category: ArticleCategory(category: "Lifestyle", subcategory: "Fashion", color: .pink))
    }
    
    var articles: [Article] {
        [
            article1,
            article2,
            article3,
            article4,
            article5,
            article6,
            article7,
            article8,
            article9,
            article10
        ]
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(articles.indices, id: \.self) { index in
                    let article = articles[index]
                    
                    HStack {
                        AsyncImage(url: URL(string: article.image)) { image in
                            image.resizable()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 100, height: 100)
                        .scaledToFill()
                        .clipped()
                        
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(article.category.category)
                                if let sub = article.category.subcategory {
                                    Text(sub)
                                }
                            }
                            .padding(5)
                            .background(article.category.color)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            
                            Text(article.title)
                                .bold()
                                .foregroundStyle(article.category.color)
                                .font(.headline)
                            
                            Text(article.description)
                                .foregroundColor(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .top))
                }
            }
            .padding().background(Color(.systemGray6)).cornerRadius(12)
        }
    }
}

#Preview {
    ContentView()
}


