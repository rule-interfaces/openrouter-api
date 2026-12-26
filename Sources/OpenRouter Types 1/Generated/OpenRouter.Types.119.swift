public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditPurchase: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var creditAmountUsd: String
        public var id: String
        public var network: String
        public var platformFeeUsd: String
        public var `protocol`: String
        public var status: OpenRouter.CreditPurchase.Status
        public var totalChargedUsd: String
        public var failureReason: String?

        public init(
            createdAt: String,
            creditAmountUsd: String,
            id: String,
            network: String,
            platformFeeUsd: String,
            protocol: String,
            status: OpenRouter.CreditPurchase.Status,
            totalChargedUsd: String,
            failureReason: String? = nil
        ) {
            self.createdAt = createdAt
            self.creditAmountUsd = creditAmountUsd
            self.id = id
            self.network = network
            self.platformFeeUsd = platformFeeUsd
            self.`protocol` = `protocol`
            self.status = status
            self.totalChargedUsd = totalChargedUsd
            self.failureReason = failureReason
        }
    }
}

extension OpenRouter.CreditPurchase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_payment": .awaitingPayment
            case "processing": .processing
            case "credited": .credited
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingPayment: "awaiting_payment"
        case .processing: "processing"
        case .credited: "credited"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.CreditPurchase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingPayment
        case processing
        case credited
        case failed
        case other(String)
    }
}
