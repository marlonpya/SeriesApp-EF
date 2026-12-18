import SwiftUI

struct ShowCard: View {
    let show: Show

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ShowPoster(url: show.imageURL)
                .frame(height: 220)
                .clipShape(.rect(cornerRadius: 12))
            Text(show.name)
                .font(.headline)
                .lineLimit(1)
            HStack {
                Text(show.year)
                Spacer()
                if let rating = show.rating {
                    Label(String(format: "%.1f", rating), systemImage: "star.fill")
                        .foregroundStyle(.orange)
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ShowCard(show: SampleShows.all[0])
        .frame(width: 170)
        .padding()
}
