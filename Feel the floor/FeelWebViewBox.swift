import Foundation
import SwiftUI

struct FeelEntryScreen: View {
    @StateObject private var loader: FeelWebLoader

    init(loader: FeelWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            FeelWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                FeelProgressIndicator(value: percent)
            case .failure(let err):
                FeelErrorIndicator(err: err)
            case .noConnection:
                FeelOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct FeelProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            FeelLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct FeelErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct FeelOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
