import Foundation

/// Converts between the domain Paste and the stored PasteRecord.
struct PasteRecordMapper {
    private let codec = AttributedStringCodec()

    func record(from paste: Paste) throws -> PasteRecord {
        PasteRecord(
            id: paste.id,
            title: paste.title,
            rtfdData: try codec.encode(paste.content.attributedText),
            plainText: paste.content.plainText,
            createdAt: paste.metadata.createdAt,
            modifiedAt: paste.metadata.modifiedAt,
            isPinned: paste.metadata.isPinned,
            languageRaw: paste.metadata.language?.rawValue,
            deletedAt: paste.metadata.deletedAt,
            imageData: paste.content.imageData
        )
    }

    func paste(from record: PasteRecord) throws -> Paste {
        Paste(
            id: record.id,
            title: record.title,
            content: PasteContent(attributedText: try codec.decode(record.rtfdData), imageData: record.imageData),
            metadata: PasteMetadata(
                createdAt: record.createdAt,
                modifiedAt: record.modifiedAt,
                isPinned: record.isPinned,
                language: record.languageRaw.flatMap(SyntaxLanguage.init(rawValue:)),
                deletedAt: record.deletedAt
            )
        )
    }

    func update(_ record: PasteRecord, from paste: Paste) throws {
        record.title = paste.title
        record.rtfdData = try codec.encode(paste.content.attributedText)
        record.plainText = paste.content.plainText
        record.modifiedAt = paste.metadata.modifiedAt
        record.isPinned = paste.metadata.isPinned
        record.languageRaw = paste.metadata.language?.rawValue
        record.deletedAt = paste.metadata.deletedAt
        record.imageData = paste.content.imageData
    }
}
