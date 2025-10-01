import Foundation

protocol NetworkRouting {
    func fetch(url: URL, completion: @escaping (Result<Data, Error>) -> Void)
}

