import Foundation
@testable import MovieQuiz
final class StubNetworkClient: NetworkRouting {
    private let emulateError: Bool

    init(emulateError: Bool) {
        self.emulateError = emulateError
    }

    func fetch(url: URL, handler completion: @escaping (Result<Data, Error>) -> Void) {
        if emulateError {
            completion(.failure(NSError(domain: "Test", code: 1, userInfo: nil)))
        } else {
            let json = """
            {
              "errorMessage": "",
              "items": [
                {
                  "id": "1",
                  "rank": "1",
                  "title": "The Shawshank Redemption",
                  "fullTitle": "The Shawshank Redemption (1994)",
                  "year": "1994",
                  "image": "https://example.com/image1.jpg",
                  "crew": "Frank Darabont (dir.), Tim Robbins, Morgan Freeman",
                  "imDbRating": "9.2",
                  "imDbRatingCount": "1234567"
                },
                {
                  "id": "2",
                  "rank": "2",
                  "title": "The Godfather",
                  "fullTitle": "The Godfather (1972)",
                  "year": "1972",
                  "image": "https://example.com/image2.jpg",
                  "crew": "Francis Ford Coppola (dir.), Marlon Brando, Al Pacino",
                  "imDbRating": "9.1",
                  "imDbRatingCount": "1122334"
                }
              ]
            }
            """
            let data = Data(json.utf8)
            completion(.success(data))
        }
    }
}
