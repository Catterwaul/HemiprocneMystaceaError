import HMError
import Testing

struct ErrorTests {
  @Test func `throw`() throws {
    typealias Return = Void
    #expect(throws: SomeError()) { try SomeError().throw() as Return }
    #expect(throws: SomeError()) { try SomeError().throw(("🐈‍⬛", 9)) as Return }
  }

  @Test func `Throwing returns a noncopyable placeholder, and accepts a noncopyable input`() {
    struct NonCopyableInt: ~Copyable { var value = 0 }
    #expect(throws: SomeError()) { _ = try SomeError().throw() as NonCopyableInt }
    #expect(throws: SomeError()) { _ = try SomeError().throw(NonCopyableInt()) as NonCopyableInt }
  }
}
