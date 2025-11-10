//
//  TitleDetailView.swift
//  BlockBiz
//
//  Created by Yash Thakur on 10/11/25.
//

import SwiftUI
import SwiftData

struct TitleDetailView: View {
    @Environment(\.dismiss) var dismiss
    let title: Title
    var titleName: String {
        (title.name ?? title.title) ?? ""
    }
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                LazyVStack(alignment: .leading) {
                    AsyncImage(url: URL(string: title.posterPath ?? "")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: geometry.size.width, height: geometry.size.height * 0.85)

//                    YoutubePlayer(videoId: "pbiQKOmsIKg")
//                        .aspectRatio(1.3, contentMode: .fit)
                    
                    Text(titleName)
                        .bold()
                        .font(.title2)
                        .padding(5)

                    
                    Text(title.overview ?? "")
                        .padding(5)
                    
                    HStack {
                        Spacer()
                        Button {
                            let saveTitle = title
                            saveTitle.title = titleName
                            modelContext.insert(saveTitle)
                            try? modelContext.save()
                            dismiss()
                            
                        } label: {
                            Text(Constants.downloadString)
                                .ghostButton()
                        }

                        Spacer()
                    }
                }
            }
        }
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
