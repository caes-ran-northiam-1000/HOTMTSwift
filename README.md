# Hold On To My Texts

A macOS and iOS rich text paste app with syntax-highlighted code blocks, a retractable sidebar of recent pastes, and local-only persistence.

## Features

- Rich text pasting and editing
- Native syntax highlighting for code snippets and blocks
- Collapsible sidebar sorted by recency, with search
- Share and export from the sidebar header
- Pin, copy, share, rename, and delete from each paste card
- Local persistence with separated storage and serialization layers

## Architecture

MVVM with SwiftUI. Views bind to view models; view models depend on `PasteRepository`, never on persistence directly.

## Requirements

- Xcode 16 or later
- iOS 17 / macOS 14 or later

## Building and Running

### Using Swift Package Manager

```bash
cd hold_on_to_my_texts
swift build
swift run
```

### Using Xcode

Open the directory in Xcode and it will recognize it as a Swift Package. To create a proper macOS app bundle:

1. Create a new macOS App target in Xcode
2. Add the existing Swift package as a dependency
3. Set the main entry point to `HoldOnToMyTextsApp`

## Testing

Unit tests live in `HoldOnToMyTextsTests`, UI tests in `HoldOnToMyTextsUITests`.

```bash
swift test
```
