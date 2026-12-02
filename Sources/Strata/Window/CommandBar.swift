import AppKit

/// The row of commands under the toolbar: New, Edit, Sort, Group and Refresh.
///
/// Every item goes through the responder chain, so the bar runs the same commands as the menus and the palette.
final class CommandBar: NSSplitViewItemAccessoryViewController {
    private let newButton = NSButton()
    private let editButton = NSButton()
    private let sortButton = NSButton()
    private let groupButton = NSButton()
    private let refreshButton = NSButton()

    override func loadView() {
        configure(newButton, title: "New", symbol: "plus", action: #selector(showNew(_:)))
        configure(editButton, title: "Edit", symbol: "pencil", action: #selector(showEdit(_:)))
        configure(sortButton, title: "Sort", symbol: "arrow.up.arrow.down", action: #selector(showSort(_:)))
        configure(groupButton, title: "Group", symbol: "rectangle.3.group", action: #selector(showGroup(_:)))
        configure(refreshButton, title: "Refresh", symbol: "arrow.clockwise", action: #selector(refresh(_:)))

        let spacer = NSView()
        spacer.setContentHuggingPriority(.init(1), for: .horizontal)
        let stack = NSStackView(views: [newButton, editButton, sortButton, groupButton, refreshButton, spacer])
        stack.spacing = 8
        stack.setClippingResistancePriority(.defaultLow, for: .horizontal)
        view = ThemeAccessoryView.bar(holding: stack)
    }

    private func configure(_ button: NSButton, title: String.LocalizationValue, symbol: String, action: Selector) {
        button.bezelStyle = .accessoryBarAction
        button.controlSize = .small
        button.image = NSImage(systemSymbolName: symbol, accessibilityDescription: nil)
        button.imagePosition = .imageLeading
        button.title = String(localized: title)
        button.target = self
        button.action = action
    }

    @objc private func showNew(_ sender: NSButton) {
        let menu = NSMenu()
        menu.addItem(command(String(localized: "New Folder"), #selector(BrowserViewController.newFolder(_:))))
        menu.addItem(command(String(localized: "New File"), #selector(BrowserViewController.newFile(_:))))
        popUp(menu, from: sender)
    }

    @objc private func showEdit(_ sender: NSButton) {
        let menu = NSMenu()
        menu.addItem(command(String(localized: "Rename"), #selector(BrowserViewController.renameSelection(_:))))
        menu.addItem(command(String(localized: "Tags…"), #selector(BrowserViewController.editTags(_:))))
        menu.addItem(command(String(localized: "Duplicate"), #selector(BrowserViewController.duplicate(_:))))
        menu.addItem(.separator())
        menu.addItem(command(String(localized: "Move to Trash"), #selector(BrowserViewController.moveToTrash(_:))))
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

    @objc private func refresh(_ sender: NSButton) {
        NSApp.sendAction(#selector(BrowserViewController.reloadFolder(_:)), to: nil, from: sender)
    }

    private func command(_ title: String, _ action: Selector) -> NSMenuItem {
        NSMenuItem(title: title, action: action, keyEquivalent: "")
    }

    private func popUp(_ menu: NSMenu, from sender: NSButton) {
        menu.popUp(positioning: nil, at: NSPoint(x: 0, y: sender.bounds.minY), in: sender)
    }
}
