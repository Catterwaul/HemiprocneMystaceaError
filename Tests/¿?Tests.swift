import HMError
import Testing
private import Thrappture

struct ErrorCoalescingOperatorTests {
  @Test func errorCoalescing() {
    let none: Bool? = .none
    #expect(try none.value ¿? { true })
    #expect(throws: Bool?.Nil.self) {
      try none.value ¿? { try none.value }
    }

    struct Error1: Error { }
    #expect(throws: Error1.self) {
      try none.value ¿? Error1().throw
    }

    struct Error2: Error { }
    #expect(throws: Error2.self) {
      try (none.value ¿? Error1().throw) ¿? Error2().throw
    }
  }

  @Test func errorCoalescing_async() async {
    await #expect(throws: SomeError.self) {
      func `throw`() async throws(SomeError) {
        throw .init()
      }
      try await (await `throw`()) ¿? `throw`
    }
  }

  @Test func transformation() async {
    #expect(throws: 🦹.👿) {
      var value: Void {
        get throws(👿) { throw .👿 }
      }
      try value ¿? 🦹.init
    }
  }

  @Test func transformation_async() async {
    await #expect(throws: 🦹.👿) {
      var value: Void {
        get async throws(👿) { throw .👿 }
      }
      try await (await value) ¿? 🦹.init
    }
  }

  @Test func `A noncopyable value is coalesced`() throws {
    struct NonCopyableInt: ~Copyable { var value = 0 }
    struct Error1: Error { }
    let value = try { () throws(Error1) -> NonCopyableInt in throw Error1() }() ¿? { NonCopyableInt(value: 3) }
    #expect(value.value == 3)
  }
}

private enum 👿: Error { case 👿 }
private enum 🦹: Error {
  case 👿, 🦹
  init(_: 👿) { self = .👿 }
}
