import AppKit
import Testing
@testable import Strata

/// The habits someone brings from Windows Explorer: its Home-tab commands, its keys, and Up beside Back and Forward.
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

    /// Explorer's Home tab, left to right, as the bar draws it.
    @Test func theCommandBarCarriesTheHomeTabCommandsInOrder() throws {
        let bar = CommandBar()
        bar.loadViewIfNeeded()
        func buttons(in view: NSView) -> [NSButton] {
            view.subviews.flatMap { ($0 as? NSButton).map { [$0] } ?? buttons(in: $0) }
        }
        #expect(buttons(in: bar.view).map(\.title) == ["New", "Cut", "Copy", "Paste", "Rename", "Delete",
                                                       "Sort", "Group", "Refresh"])
    }

    /// The file commands keep the shortcuts Explorer taught, and reach the browser's own actions.
    @Test func cutCopyAndPasteKeepTheirShortcuts() {
        #expect(StrataCommand.cut.key == "x" && StrataCommand.cut.modifiers == .command)
        #expect(StrataCommand.copy.key == "c" && StrataCommand.copy.modifiers == .command)
        #expect(StrataCommand.paste.key == "v" && StrataCommand.paste.modifiers == .command)
        #expect(StrataCommand.cut.action == #selector(BrowserViewController.cut(_:)))
        #expect(StrataCommand.copy.action == #selector(BrowserViewController.copy(_:)))
        #expect(StrataCommand.paste.action == #selector(BrowserViewController.paste(_:)))
    }
}
