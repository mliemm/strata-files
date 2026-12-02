import AppKit

/// The row of commands under the toolbar, in the order Windows Explorer's Home tab uses: New, Cut, Copy, Paste,
/// Rename, Delete, then Sort, Group and Refresh.
///
/// Every item goes through the responder chain, so the bar runs the same commands as the menus and the palette.
final class CommandBar: NSSplitViewItemAccessoryViewController {
    private let newButton = NSButton()
    private let cutButton = NSButton()
    private let copyButton = NSButton()
    private let pasteButton = NSButton()
    private let renameButton = NSButton()
    private let deleteButton = NSButton()
    private let sortButton = NSButton()
    private let groupButton = NSButton()
    private let refreshButton = NSButton()

    override func loadView() {
        configure(newButton, title: "New", symbol: "plus", action: #selector(showNew(_:)))
        configureAction(cutButton, title: "Cut", symbol: "scissors", selector: #selector(BrowserViewController.cut(_:)))
        configureAction(copyButton, title: "Copy", symbol: "doc.on.doc", selector: #selector(BrowserViewController.copy(_:)))
        configureAction(pasteButton, title: "Paste", symbol: "doc.on.clipboard", selector: #selector(BrowserViewController.paste(_:)))
        configureAction(renameButton, title: "Rename", symbol: "pencil", selector: #selector(BrowserViewController.renameSelection(_:)))
        configureAction(deleteButton, title: "Delete", symbol: "trash", selector: #selector(BrowserViewController.moveToTrash(_:)))
        configure(sortButton, title: "Sort", symbol: "arrow.up.arrow.down", action: #selector(showSort(_:)))
        configure(groupButton, title: "Group", symbol: "rectangle.3.group", action: #selector(showGroup(_:)))
        configureAction(refreshButton, title: "Refresh", symbol: "arrow.clockwise", selector: #selector(BrowserViewController.reloadFolder(_:)))

        let spacer = NSView()
        spacer.setContentHuggingPriority(.init(1), for: .horizontal)
        let stack = NSStackView(views: [newButton, cutButton, copyButton, pasteButton, renameButton, deleteButton,
                                        sortButton, groupButton, refreshButton, spacer])
        stack.spacing = 6
        stack.setClippingResistancePriority(.defaultLow, for: .horizontal)
        view = ThemeAccessoryView.bar(holding: stack)
    }

    /// A button that opens a menu of its own.
    private func configure(_ button: NSButton, title: String.LocalizationValue, symbol: String, action: Selector) {
        style(button, title: title, symbol: symbol)
        button.target = self
        button.action = action
    }

    /// A button that runs a command through the responder chain, like the menu item it repeats.
    private func configureAction(_ button: NSButton, title: String.LocalizationValue, symbol: String, selector: Selector) {
        style(button, title: title, symbol: symbol)
        button.target = nil
        button.action = selector
    }

    private func style(_ button: NSButton, title: String.LocalizationValue, symbol: String) {
        button.bezelStyle = .accessoryBarAction
        button.controlSize = .small
        button.image = NSImage(systemSymbolName: symbol, accessibilityDescription: nil)
        button.imagePosition = .imageLeading
        button.title = String(localized: title)
    }

    @objc private func showNew(_ sender: NSButton) {
        let menu = NSMenu()
        menu.addItem(command(String(localized: "New Folder"), #selector(BrowserViewController.newFolder(_:))))
        menu.addItem(command(String(localized: "New File"), #selector(BrowserViewController.newFile(_:))))
        popUp(menu, from: sender)
    }

    /// The same orders as the list's column headers, in the order `sortBy(_:)` reads its tag.
    @objc private func showSort(_ sender: NSButton) {
        let titles: [String.LocalizationValue] = ["Name", "Kind", "Date Modified", "Date Created", "Size", "Tags"]
        let menu = NSMenu()
        for (index, title) in titles.enumerated() {
            let item = command(String(localized: title), #selector(BrowserViewController.sortBy(_:)))
            item.tag = index
            menu.addItem(item)
        }
        popUp(menu, from: sender)
    }

    @objc private func showGroup(_ sender: NSButton) {
        let menu = NSMenu()
        for grouping in FolderGrouping.allCases {
            let item = command(grouping.title, #selector(BrowserViewController.groupBy(_:)))
            item.representedObject = grouping.rawValue
            menu.addItem(item)
        }
        popUp(menu, from: sender)
    }

    private func command(_ title: String, _ action: Selector) -> NSMenuItem {
        NSMenuItem(title: title, action: action, keyEquivalent: "")
    }

    private func popUp(_ menu: NSMenu, from sender: NSButton) {
        menu.popUp(positioning: nil, at: NSPoint(x: 0, y: sender.bounds.minY), in: sender)
    }
}
