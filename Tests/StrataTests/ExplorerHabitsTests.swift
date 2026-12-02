import AppKit
import Testing
@testable import Strata

/// The habits someone brings from Windows Explorer: F2 renames, and Up sits beside Back and Forward.
@Suite struct ExplorerHabitsTests {
    @Test func renameAnswersF2WithNoModifier() throws {
        let item = StrataCommand.renameSelectionAlias.menuItem()
        let f2 = try #require(UnicodeScalar(NSF2FunctionKey).map { String(Character($0)) })
        #expect(item.keyEquivalent == f2)
        #expect(item.keyEquivalentModifierMask.isEmpty)
        #expect(item.action == #selector(BrowserViewController.renameSelection(_:)))
    }

    @Test func refreshAnswersF5WithNoModifier() throws {
        let item = StrataCommand.reloadFolderAlias.menuItem()
        let f5 = try #require(UnicodeScalar(NSF5FunctionKey).map { String(Character($0)) })
        #expect(item.keyEquivalent == f5)
        #expect(item.keyEquivalentModifierMask.isEmpty)
        #expect(item.action == #selector(BrowserViewController.reloadFolder(_:)))
    }

    @Test func theToolbarPutsUpAfterBackAndForward() throws {
        let ids = BrowserToolbar.defaults
        let up = BrowserToolbar.identifier(.goToEnclosingFolder)
        let back = try #require(ids.firstIndex(of: .back))
        let forward = try #require(ids.firstIndex(of: .forward))
        let index = try #require(ids.firstIndex(of: up))
        #expect(back < forward)
        #expect(forward < index)
        #expect(BrowserToolbar.allowed.contains(up))
    }
}
