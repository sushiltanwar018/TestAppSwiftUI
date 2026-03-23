//
//  LoginViewModelTests.swift
//  TestApp
//
//  Created by Sushil Kumar1 on 18/03/26.
//

import XCTest
@testable import TestApp


final class LoginViewModelTests: XCTestCase {

    var vm: LoginViewModel!

    override func setUp() {
        vm = LoginViewModel()
    }

    func testLoginSuccess() {
        vm.username = "Admin"
        vm.password = "1234"

        XCTAssertTrue(vm.login())
        XCTAssertTrue(vm.isLoggedIn)
    }

    func testLoginFailure() {
        vm.username = "wrong"
        vm.password = "wrong"

        XCTAssertFalse(vm.login())
        XCTAssertFalse(vm.isLoggedIn)
    }

    func testLogoutClearsState() {
        vm.isLoggedIn = true
        vm.password = "1234"

        vm.logout()

        XCTAssertFalse(vm.isLoggedIn)
        XCTAssertEqual(vm.password, "")
    }
}
