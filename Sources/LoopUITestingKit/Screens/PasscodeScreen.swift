//
//  PasscodeScreen.swift
//  LoopUITestingKit
//
//  Created by Petr Žywczok on 30.04.2025.
//

import XCTest

public final class PasscodeScreen: BaseScreen {
    
    // MARK: Elements

    private var passcodeEntry: XCUIElement { springBoard.secureTextFields["Passcode field"] }

    // MARK: Actions
    
    public func setPasscode() {
        passcodeEntry.safeTap()
        passcodeEntry.typeText("1\n")
    }
    
    public func cancelPasscode() {
        // iOS 27 disables Return while the passcode is empty, so close the sheet instead.
        _ = passcodeEntry.safeExists
        springBoard.buttons["Cancel"].safeTap()
    }
    
    // MARK: Verifications
    
    public var passcodeEntryExists: Bool { passcodeEntry.safeExists }
}
