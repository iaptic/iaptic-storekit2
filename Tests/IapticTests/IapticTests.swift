import XCTest
@testable import Iaptic

final class IapticTests: XCTestCase {
    func testInitialization() {
        // This is a simple test to ensure the validator can be initialized
        let validator = Iaptic(
            appName: "test-app", 
            publicKey: "test-key"
        )
        XCTAssertNotNil(validator)
    }

    func testErrorResponseNumericCode() {
        let result = ValidationResult.fromErrorResponse(["ok": false, "code": 6778002, "message": "Connection failed"])
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.errorCode, "6778002")
        XCTAssertEqual(result.errorMessage, "Connection failed")
        XCTAssertTrue(result.isTemporaryFailure)
    }
    
    func testErrorResponseStringCode() {
        let result = ValidationResult.fromErrorResponse(["ok": false, "code": "6778001"])
        XCTAssertEqual(result.errorCode, "6778001")
        XCTAssertFalse(result.isTemporaryFailure)
    }
    
    func testErrorResponseMissingCode() {
        let result = ValidationResult.fromErrorResponse(["ok": false])
        XCTAssertNil(result.errorCode)
        XCTAssertFalse(result.isTemporaryFailure)
    }
}
