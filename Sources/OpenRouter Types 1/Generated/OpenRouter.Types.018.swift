public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension OpenRouter {
    public indirect enum BatchListTimestampForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case any(OpenRouter.BatchListTimestampForm.`Any`)
    }
}

extension OpenRouter.BatchListTimestampForm.`Any` {
    public static var fields: OpenRouter.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenRouter.read(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields, node) { return .date(value) }
                if let value = OpenRouter.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields.serialize(value, into: &node)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension OpenRouter.BatchListTimestampForm {
    public static var fields: OpenRouter.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenRouter.read(String.fields, node) { return .text(value) }
                if let value = OpenRouter.read(OpenRouter.BatchListTimestampForm.`Any`.fields, node) { return .any(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .any(let value): try OpenRouter.BatchListTimestampForm.`Any`.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenRouter.BatchListTimestampForm {
    public indirect enum `Any`: Hashable, Sendable, Form.Coded {
        case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}
