import Foundation

// MARK: - Product List Wrapper
struct ProductListResponseWrapper: Codable {
    let status: Bool?
    let message: String?
    let items: [ProductListResponse]

    static func decode(from data: Data) -> ProductListResponseWrapper? {
        do {
            return try JSONDecoder().decode(ProductListResponseWrapper.self, from: data)
        } catch {
            print("ProductList decode error:", error.localizedDescription)
            print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
            return nil
        }
    }
}

// MARK: - Product Item
struct ProductListResponse: Codable {
    let id: String?
    let title: String?
    let description: String?
    let price: Double?
    let currency: String?
    let owner: String?
    let createdBy: String?
    let imageUrl: String?
    let available: Bool?
    let createdAt: String?
    let updatedAt: String?
    let v: Int?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title
        case description
        case price
        case currency
        case owner
        case createdBy
        case imageUrl
        case available
        case createdAt
        case updatedAt
        case v = "__v"
    }
}

// MARK: - My NFT List Wrapper
// MARK: - My NFT List Wrapper
struct MyNFTListResponseWrapper: Codable {
    let status: Bool?
    let message: String?
    let items: [MyNFTListDataModel]

    static func decode(from data: Data) -> MyNFTListResponseWrapper? {
        do {
            return try JSONDecoder().decode(MyNFTListResponseWrapper.self, from: data)
        } catch {
            print("MyNFTList decode error:", error.localizedDescription)
            print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
            return nil
        }
    }
}


// MARK: - My NFT Item
// MARK: - My NFT Item
struct MyNFTListDataModel: Codable {
    let id: String?
    let title: String?
    let description: String?
    let currency: String?
    let price: Double?
    let owner: String?
    let createdBy: String?
    let imageUrl: String?
    let available: Bool?
    let v: Int?
    let createdAt: String?
    let updatedAt: String?
    let purchasedAt: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title
        case description
        case currency
        case price
        case owner
        case createdBy
        case imageUrl
        case available
        case v = "__v"
        case createdAt
        case updatedAt
        case purchasedAt
    }
}



// MARK: - Coin List Wrapper
struct CoinListResponseWrapper: Codable {
    let status: Bool?
    let message: String?
    let coins: [CoinListDataModel]

    static func decode(from data: Data) -> CoinListResponseWrapper? {
        do {
            return try JSONDecoder().decode(CoinListResponseWrapper.self, from: data)
        } catch {
            print("CoinList decode error:", error.localizedDescription)
            print("RAW JSON:", String(data: data, encoding: .utf8) ?? "nil")
            return nil
        }
    }
}

// MARK: - Coin Item
struct CoinListDataModel: Codable {
    let symbol: String?
    let balance: Double?

    enum CodingKeys: String, CodingKey {
        case symbol
        case balance
    }
}

// MARK: - Server Error
nonisolated struct ServerError: Decodable {
    let error: String
}
