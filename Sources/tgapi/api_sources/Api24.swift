extension Api {
    enum UserStatus: TypeConstructorDescription {
        class Cons_userStatusLastMonth: TypeConstructorDescription {
            var flags: Int32
            init(flags: Int32) {
                self.flags = flags
            }
        }
        class Cons_userStatusLastWeek: TypeConstructorDescription {
            var flags: Int32
            init(flags: Int32) {
                self.flags = flags
            }
        }
        class Cons_userStatusOffline: TypeConstructorDescription {
            var wasOnline: Int32
            init(wasOnline: Int32) {
                self.wasOnline = wasOnline
            }
        }
        class Cons_userStatusOnline: TypeConstructorDescription {
            var expires: Int32
            init(expires: Int32) {
                self.expires = expires
            }
        }
        class Cons_userStatusRecently: TypeConstructorDescription {
            var flags: Int32
            init(flags: Int32) {
                self.flags = flags
            }
        }
        case userStatusEmpty
        case userStatusLastMonth(Cons_userStatusLastMonth)
        case userStatusLastWeek(Cons_userStatusLastWeek)
        case userStatusOffline(Cons_userStatusOffline)
        case userStatusOnline(Cons_userStatusOnline)
        case userStatusRecently(Cons_userStatusRecently)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .userStatusEmpty:
                if boxed {
                    buffer.appendInt32(164646985)
                }
                break
            case .userStatusLastMonth(let _data):
                if boxed {
                    buffer.appendInt32(1703516023)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                break
            case .userStatusLastWeek(let _data):
                if boxed {
                    buffer.appendInt32(1410997530)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                break
            case .userStatusOffline(let _data):
                if boxed {
                    buffer.appendInt32(9203775)
                }
                serializeInt32(_data.wasOnline, buffer: buffer, boxed: false)
                break
            case .userStatusOnline(let _data):
                if boxed {
                    buffer.appendInt32(-306628279)
                }
                serializeInt32(_data.expires, buffer: buffer, boxed: false)
                break
            case .userStatusRecently(let _data):
                if boxed {
                    buffer.appendInt32(2065268168)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                break
            }
        }

        static func parse_userStatusEmpty(_ reader: BufferReader) -> UserStatus? {
            return Api.UserStatus.userStatusEmpty
        }
        static func parse_userStatusLastMonth(_ reader: BufferReader) -> UserStatus? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.UserStatus.userStatusLastMonth(Cons_userStatusLastMonth(flags: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_userStatusLastWeek(_ reader: BufferReader) -> UserStatus? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.UserStatus.userStatusLastWeek(Cons_userStatusLastWeek(flags: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_userStatusOffline(_ reader: BufferReader) -> UserStatus? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.UserStatus.userStatusOffline(Cons_userStatusOffline(wasOnline: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_userStatusOnline(_ reader: BufferReader) -> UserStatus? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.UserStatus.userStatusOnline(Cons_userStatusOnline(expires: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_userStatusRecently(_ reader: BufferReader) -> UserStatus? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.UserStatus.userStatusRecently(Cons_userStatusRecently(flags: _1!))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum UserWallet: TypeConstructorDescription {
        class Cons_userWallet: TypeConstructorDescription {
            var flags: Int32
            var address: String
            var balance: Int64
            var publicKey: Buffer?
            var stateInit: Buffer?
            init(flags: Int32, address: String, balance: Int64, publicKey: Buffer?, stateInit: Buffer?) {
                self.flags = flags
                self.address = address
                self.balance = balance
                self.publicKey = publicKey
                self.stateInit = stateInit
            }
        }
        case userWallet(Cons_userWallet)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .userWallet(let _data):
                if boxed {
                    buffer.appendInt32(1162684215)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.address, buffer: buffer, boxed: false)
                serializeInt64(_data.balance, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeBytes(_data.publicKey!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeBytes(_data.stateInit!, buffer: buffer, boxed: false)
                }
                break
            }
        }

        static func parse_userWallet(_ reader: BufferReader) -> UserWallet? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: Int64?
            _3 = reader.readInt64()
            var _4: Buffer?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _4 = parseBytes(reader)
            }
            var _5: Buffer?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _5 = parseBytes(reader)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _4 != nil
            let _c5 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _5 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 {
                return Api.UserWallet.userWallet(Cons_userWallet(flags: _1!, address: _2!, balance: _3!, publicKey: _4, stateInit: _5))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum Username: TypeConstructorDescription {
        class Cons_username: TypeConstructorDescription {
            var flags: Int32
            var username: String
            init(flags: Int32, username: String) {
                self.flags = flags
                self.username = username
            }
        }
        case username(Cons_username)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .username(let _data):
                if boxed {
                    buffer.appendInt32(-1274595769)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.username, buffer: buffer, boxed: false)
                break
            }
        }

        static func parse_username(_ reader: BufferReader) -> Username? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            if _c1 && _c2 {
                return Api.Username.username(Cons_username(flags: _1!, username: _2!))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum VideoSize: TypeConstructorDescription {
        class Cons_videoSize: TypeConstructorDescription {
            var flags: Int32
            var type: String
            var w: Int32
            var h: Int32
            var size: Int32
            var videoStartTs: Double?
            init(flags: Int32, type: String, w: Int32, h: Int32, size: Int32, videoStartTs: Double?) {
                self.flags = flags
                self.type = type
                self.w = w
                self.h = h
                self.size = size
                self.videoStartTs = videoStartTs
            }
        }
        class Cons_videoSizeEmojiMarkup: TypeConstructorDescription {
            var emojiId: Int64
            var backgroundColors: [Int32]
            init(emojiId: Int64, backgroundColors: [Int32]) {
                self.emojiId = emojiId
                self.backgroundColors = backgroundColors
            }
        }
        class Cons_videoSizeStickerMarkup: TypeConstructorDescription {
            var stickerset: Api.InputStickerSet
            var stickerId: Int64
            var backgroundColors: [Int32]
            init(stickerset: Api.InputStickerSet, stickerId: Int64, backgroundColors: [Int32]) {
                self.stickerset = stickerset
                self.stickerId = stickerId
                self.backgroundColors = backgroundColors
            }
        }
        case videoSize(Cons_videoSize)
        case videoSizeEmojiMarkup(Cons_videoSizeEmojiMarkup)
        case videoSizeStickerMarkup(Cons_videoSizeStickerMarkup)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .videoSize(let _data):
                if boxed {
                    buffer.appendInt32(-567037804)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.type, buffer: buffer, boxed: false)
                serializeInt32(_data.w, buffer: buffer, boxed: false)
                serializeInt32(_data.h, buffer: buffer, boxed: false)
                serializeInt32(_data.size, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeDouble(_data.videoStartTs!, buffer: buffer, boxed: false)
                }
                break
            case .videoSizeEmojiMarkup(let _data):
                if boxed {
                    buffer.appendInt32(-128171716)
                }
                serializeInt64(_data.emojiId, buffer: buffer, boxed: false)
                buffer.appendInt32(481674261)
                buffer.appendInt32(Int32(_data.backgroundColors.count))
                for item in _data.backgroundColors {
                    serializeInt32(item, buffer: buffer, boxed: false)
                }
                break
            case .videoSizeStickerMarkup(let _data):
                if boxed {
                    buffer.appendInt32(228623102)
                }
                _data.stickerset.serialize(buffer, true)
                serializeInt64(_data.stickerId, buffer: buffer, boxed: false)
                buffer.appendInt32(481674261)
                buffer.appendInt32(Int32(_data.backgroundColors.count))
                for item in _data.backgroundColors {
                    serializeInt32(item, buffer: buffer, boxed: false)
                }
                break
            }
        }

        static func parse_videoSize(_ reader: BufferReader) -> VideoSize? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: Int32?
            _3 = reader.readInt32()
            var _4: Int32?
            _4 = reader.readInt32()
            var _5: Int32?
            _5 = reader.readInt32()
            var _6: Double?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _6 = reader.readDouble()
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            let _c5 = _5 != nil
            let _c6 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _6 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 && _c6 {
                return Api.VideoSize.videoSize(Cons_videoSize(flags: _1!, type: _2!, w: _3!, h: _4!, size: _5!, videoStartTs: _6))
            }
            else {
                return nil
            }
        }
        static func parse_videoSizeEmojiMarkup(_ reader: BufferReader) -> VideoSize? {
            var _1: Int64?
            _1 = reader.readInt64()
            var _2: [Int32]?
            if let _ = reader.readInt32() {
                _2 = Api.parseVector(reader, elementSignature: -1471112230, elementType: Int32.self)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            if _c1 && _c2 {
                return Api.VideoSize.videoSizeEmojiMarkup(Cons_videoSizeEmojiMarkup(emojiId: _1!, backgroundColors: _2!))
            }
            else {
                return nil
            }
        }
        static func parse_videoSizeStickerMarkup(_ reader: BufferReader) -> VideoSize? {
            var _1: Api.InputStickerSet?
            if let signature = reader.readInt32() {
                _1 = Api.parse(reader, signature: signature) as? Api.InputStickerSet
            }
            var _2: Int64?
            _2 = reader.readInt64()
            var _3: [Int32]?
            if let _ = reader.readInt32() {
                _3 = Api.parseVector(reader, elementSignature: -1471112230, elementType: Int32.self)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            if _c1 && _c2 && _c3 {
                return Api.VideoSize.videoSizeStickerMarkup(Cons_videoSizeStickerMarkup(stickerset: _1!, stickerId: _2!, backgroundColors: _3!))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WallPaper: TypeConstructorDescription {
        class Cons_wallPaper: TypeConstructorDescription {
            var id: Int64
            var flags: Int32
            var accessHash: Int64
            var slug: String
            var document: Api.Document
            var settings: Api.WallPaperSettings?
            init(id: Int64, flags: Int32, accessHash: Int64, slug: String, document: Api.Document, settings: Api.WallPaperSettings?) {
                self.id = id
                self.flags = flags
                self.accessHash = accessHash
                self.slug = slug
                self.document = document
                self.settings = settings
            }
        }
        class Cons_wallPaperNoFile: TypeConstructorDescription {
            var id: Int64
            var flags: Int32
            var settings: Api.WallPaperSettings?
            init(id: Int64, flags: Int32, settings: Api.WallPaperSettings?) {
                self.id = id
                self.flags = flags
                self.settings = settings
            }
        }
        case wallPaper(Cons_wallPaper)
        case wallPaperNoFile(Cons_wallPaperNoFile)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .wallPaper(let _data):
                if boxed {
                    buffer.appendInt32(-1539849235)
                }
                serializeInt64(_data.id, buffer: buffer, boxed: false)
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeInt64(_data.accessHash, buffer: buffer, boxed: false)
                serializeString(_data.slug, buffer: buffer, boxed: false)
                _data.document.serialize(buffer, true)
                if Int(_data.flags) & Int(1 << 2) != 0 {
                    _data.settings!.serialize(buffer, true)
                }
                break
            case .wallPaperNoFile(let _data):
                if boxed {
                    buffer.appendInt32(-528465642)
                }
                serializeInt64(_data.id, buffer: buffer, boxed: false)
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 2) != 0 {
                    _data.settings!.serialize(buffer, true)
                }
                break
            }
        }

        static func parse_wallPaper(_ reader: BufferReader) -> WallPaper? {
            var _1: Int64?
            _1 = reader.readInt64()
            var _2: Int32?
            _2 = reader.readInt32()
            var _3: Int64?
            _3 = reader.readInt64()
            var _4: String?
            _4 = parseString(reader)
            var _5: Api.Document?
            if let signature = reader.readInt32() {
                _5 = Api.parse(reader, signature: signature) as? Api.Document
            }
            var _6: Api.WallPaperSettings?
            if Int(_2 ?? 0) & Int(1 << 2) != 0 {
                if let signature = reader.readInt32() {
                    _6 = Api.parse(reader, signature: signature) as? Api.WallPaperSettings
                }
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            let _c5 = _5 != nil
            let _c6 = (Int(_2 ?? 0) & Int(1 << 2) == 0) || _6 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 && _c6 {
                return Api.WallPaper.wallPaper(Cons_wallPaper(id: _1!, flags: _2!, accessHash: _3!, slug: _4!, document: _5!, settings: _6))
            }
            else {
                return nil
            }
        }
        static func parse_wallPaperNoFile(_ reader: BufferReader) -> WallPaper? {
            var _1: Int64?
            _1 = reader.readInt64()
            var _2: Int32?
            _2 = reader.readInt32()
            var _3: Api.WallPaperSettings?
            if Int(_2 ?? 0) & Int(1 << 2) != 0 {
                if let signature = reader.readInt32() {
                    _3 = Api.parse(reader, signature: signature) as? Api.WallPaperSettings
                }
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_2 ?? 0) & Int(1 << 2) == 0) || _3 != nil
            if _c1 && _c2 && _c3 {
                return Api.WallPaper.wallPaperNoFile(Cons_wallPaperNoFile(id: _1!, flags: _2!, settings: _3))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WallPaperSettings: TypeConstructorDescription {
        class Cons_wallPaperSettings: TypeConstructorDescription {
            var flags: Int32
            var backgroundColor: Int32?
            var secondBackgroundColor: Int32?
            var thirdBackgroundColor: Int32?
            var fourthBackgroundColor: Int32?
            var intensity: Int32?
            var rotation: Int32?
            var emoticon: String?
            init(flags: Int32, backgroundColor: Int32?, secondBackgroundColor: Int32?, thirdBackgroundColor: Int32?, fourthBackgroundColor: Int32?, intensity: Int32?, rotation: Int32?, emoticon: String?) {
                self.flags = flags
                self.backgroundColor = backgroundColor
                self.secondBackgroundColor = secondBackgroundColor
                self.thirdBackgroundColor = thirdBackgroundColor
                self.fourthBackgroundColor = fourthBackgroundColor
                self.intensity = intensity
                self.rotation = rotation
                self.emoticon = emoticon
            }
        }
        case wallPaperSettings(Cons_wallPaperSettings)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .wallPaperSettings(let _data):
                if boxed {
                    buffer.appendInt32(925826256)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeInt32(_data.backgroundColor!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 4) != 0 {
                    serializeInt32(_data.secondBackgroundColor!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 5) != 0 {
                    serializeInt32(_data.thirdBackgroundColor!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 6) != 0 {
                    serializeInt32(_data.fourthBackgroundColor!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 3) != 0 {
                    serializeInt32(_data.intensity!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 4) != 0 {
                    serializeInt32(_data.rotation!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 7) != 0 {
                    serializeString(_data.emoticon!, buffer: buffer, boxed: false)
                }
                break
            }
        }

        static func parse_wallPaperSettings(_ reader: BufferReader) -> WallPaperSettings? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: Int32?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _2 = reader.readInt32()
            }
            var _3: Int32?
            if Int(_1 ?? 0) & Int(1 << 4) != 0 {
                _3 = reader.readInt32()
            }
            var _4: Int32?
            if Int(_1 ?? 0) & Int(1 << 5) != 0 {
                _4 = reader.readInt32()
            }
            var _5: Int32?
            if Int(_1 ?? 0) & Int(1 << 6) != 0 {
                _5 = reader.readInt32()
            }
            var _6: Int32?
            if Int(_1 ?? 0) & Int(1 << 3) != 0 {
                _6 = reader.readInt32()
            }
            var _7: Int32?
            if Int(_1 ?? 0) & Int(1 << 4) != 0 {
                _7 = reader.readInt32()
            }
            var _8: String?
            if Int(_1 ?? 0) & Int(1 << 7) != 0 {
                _8 = parseString(reader)
            }
            let _c1 = _1 != nil
            let _c2 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 4) == 0) || _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 5) == 0) || _4 != nil
            let _c5 = (Int(_1 ?? 0) & Int(1 << 6) == 0) || _5 != nil
            let _c6 = (Int(_1 ?? 0) & Int(1 << 3) == 0) || _6 != nil
            let _c7 = (Int(_1 ?? 0) & Int(1 << 4) == 0) || _7 != nil
            let _c8 = (Int(_1 ?? 0) & Int(1 << 7) == 0) || _8 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 && _c6 && _c7 && _c8 {
                return Api.WallPaperSettings.wallPaperSettings(Cons_wallPaperSettings(flags: _1!, backgroundColor: _2, secondBackgroundColor: _3, thirdBackgroundColor: _4, fourthBackgroundColor: _5, intensity: _6, rotation: _7, emoticon: _8))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WalletOnchainGiftAction: TypeConstructorDescription {
        class Cons_walletOnchainGiftActionChangePrice: TypeConstructorDescription {
            var flags: Int32
            var oldPrice: Int64?
            var newPrice: Int64
            init(flags: Int32, oldPrice: Int64?, newPrice: Int64) {
                self.flags = flags
                self.oldPrice = oldPrice
                self.newPrice = newPrice
            }
        }
        class Cons_walletOnchainGiftActionOfferAccept: TypeConstructorDescription {
            var flags: Int32
            var offerAddress: String
            var counterpartyAddress: String
            var price: Int64
            var serviceFee: Int64
            init(flags: Int32, offerAddress: String, counterpartyAddress: String, price: Int64, serviceFee: Int64) {
                self.flags = flags
                self.offerAddress = offerAddress
                self.counterpartyAddress = counterpartyAddress
                self.price = price
                self.serviceFee = serviceFee
            }
        }
        class Cons_walletOnchainGiftActionOfferCancel: TypeConstructorDescription {
            var flags: Int32
            var offerAddress: String
            var counterpartyAddress: String?
            var price: Int64?
            var refundAmount: Int64
            var fine: Int64?
            init(flags: Int32, offerAddress: String, counterpartyAddress: String?, price: Int64?, refundAmount: Int64, fine: Int64?) {
                self.flags = flags
                self.offerAddress = offerAddress
                self.counterpartyAddress = counterpartyAddress
                self.price = price
                self.refundAmount = refundAmount
                self.fine = fine
            }
        }
        class Cons_walletOnchainGiftActionOfferCreate: TypeConstructorDescription {
            var flags: Int32
            var offerAddress: String
            var counterpartyAddress: String?
            var price: Int64
            var amount: Int64
            var serviceFee: Int64
            var expiresAt: Int32?
            init(flags: Int32, offerAddress: String, counterpartyAddress: String?, price: Int64, amount: Int64, serviceFee: Int64, expiresAt: Int32?) {
                self.flags = flags
                self.offerAddress = offerAddress
                self.counterpartyAddress = counterpartyAddress
                self.price = price
                self.amount = amount
                self.serviceFee = serviceFee
                self.expiresAt = expiresAt
            }
        }
        class Cons_walletOnchainGiftActionOfferDecline: TypeConstructorDescription {
            var flags: Int32
            var offerAddress: String
            var counterpartyAddress: String?
            var price: Int64?
            var refundAmount: Int64
            init(flags: Int32, offerAddress: String, counterpartyAddress: String?, price: Int64?, refundAmount: Int64) {
                self.flags = flags
                self.offerAddress = offerAddress
                self.counterpartyAddress = counterpartyAddress
                self.price = price
                self.refundAmount = refundAmount
            }
        }
        class Cons_walletOnchainGiftActionOfferExpire: TypeConstructorDescription {
            var flags: Int32
            var offerAddress: String
            var counterpartyAddress: String?
            var price: Int64?
            var refundAmount: Int64
            init(flags: Int32, offerAddress: String, counterpartyAddress: String?, price: Int64?, refundAmount: Int64) {
                self.flags = flags
                self.offerAddress = offerAddress
                self.counterpartyAddress = counterpartyAddress
                self.price = price
                self.refundAmount = refundAmount
            }
        }
        case walletOnchainGiftActionBuy
        case walletOnchainGiftActionChangePrice(Cons_walletOnchainGiftActionChangePrice)
        case walletOnchainGiftActionDelist
        case walletOnchainGiftActionOfferAccept(Cons_walletOnchainGiftActionOfferAccept)
        case walletOnchainGiftActionOfferCancel(Cons_walletOnchainGiftActionOfferCancel)
        case walletOnchainGiftActionOfferCreate(Cons_walletOnchainGiftActionOfferCreate)
        case walletOnchainGiftActionOfferDecline(Cons_walletOnchainGiftActionOfferDecline)
        case walletOnchainGiftActionOfferExpire(Cons_walletOnchainGiftActionOfferExpire)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .walletOnchainGiftActionBuy:
                if boxed {
                    buffer.appendInt32(-114117331)
                }
                break
            case .walletOnchainGiftActionChangePrice(let _data):
                if boxed {
                    buffer.appendInt32(1208637885)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeInt64(_data.oldPrice!, buffer: buffer, boxed: false)
                }
                serializeInt64(_data.newPrice, buffer: buffer, boxed: false)
                break
            case .walletOnchainGiftActionDelist:
                if boxed {
                    buffer.appendInt32(-1710739570)
                }
                break
            case .walletOnchainGiftActionOfferAccept(let _data):
                if boxed {
                    buffer.appendInt32(-187298232)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.offerAddress, buffer: buffer, boxed: false)
                serializeString(_data.counterpartyAddress, buffer: buffer, boxed: false)
                serializeInt64(_data.price, buffer: buffer, boxed: false)
                serializeInt64(_data.serviceFee, buffer: buffer, boxed: false)
                break
            case .walletOnchainGiftActionOfferCancel(let _data):
                if boxed {
                    buffer.appendInt32(1707653005)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.offerAddress, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.counterpartyAddress!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 1) != 0 {
                    serializeInt64(_data.price!, buffer: buffer, boxed: false)
                }
                serializeInt64(_data.refundAmount, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 2) != 0 {
                    serializeInt64(_data.fine!, buffer: buffer, boxed: false)
                }
                break
            case .walletOnchainGiftActionOfferCreate(let _data):
                if boxed {
                    buffer.appendInt32(-451948018)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.offerAddress, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.counterpartyAddress!, buffer: buffer, boxed: false)
                }
                serializeInt64(_data.price, buffer: buffer, boxed: false)
                serializeInt64(_data.amount, buffer: buffer, boxed: false)
                serializeInt64(_data.serviceFee, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 1) != 0 {
                    serializeInt32(_data.expiresAt!, buffer: buffer, boxed: false)
                }
                break
            case .walletOnchainGiftActionOfferDecline(let _data):
                if boxed {
                    buffer.appendInt32(-978823956)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.offerAddress, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.counterpartyAddress!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 1) != 0 {
                    serializeInt64(_data.price!, buffer: buffer, boxed: false)
                }
                serializeInt64(_data.refundAmount, buffer: buffer, boxed: false)
                break
            case .walletOnchainGiftActionOfferExpire(let _data):
                if boxed {
                    buffer.appendInt32(-628781360)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.offerAddress, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.counterpartyAddress!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 1) != 0 {
                    serializeInt64(_data.price!, buffer: buffer, boxed: false)
                }
                serializeInt64(_data.refundAmount, buffer: buffer, boxed: false)
                break
            }
        }

        static func parse_walletOnchainGiftActionBuy(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            return Api.WalletOnchainGiftAction.walletOnchainGiftActionBuy
        }
        static func parse_walletOnchainGiftActionChangePrice(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: Int64?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _2 = reader.readInt64()
            }
            var _3: Int64?
            _3 = reader.readInt64()
            let _c1 = _1 != nil
            let _c2 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _2 != nil
            let _c3 = _3 != nil
            if _c1 && _c2 && _c3 {
                return Api.WalletOnchainGiftAction.walletOnchainGiftActionChangePrice(Cons_walletOnchainGiftActionChangePrice(flags: _1!, oldPrice: _2, newPrice: _3!))
            }
            else {
                return nil
            }
        }
        static func parse_walletOnchainGiftActionDelist(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            return Api.WalletOnchainGiftAction.walletOnchainGiftActionDelist
        }
        static func parse_walletOnchainGiftActionOfferAccept(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            _3 = parseString(reader)
            var _4: Int64?
            _4 = reader.readInt64()
            var _5: Int64?
            _5 = reader.readInt64()
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            let _c5 = _5 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 {
                return Api.WalletOnchainGiftAction.walletOnchainGiftActionOfferAccept(Cons_walletOnchainGiftActionOfferAccept(flags: _1!, offerAddress: _2!, counterpartyAddress: _3!, price: _4!, serviceFee: _5!))
            }
            else {
                return nil
            }
        }
        static func parse_walletOnchainGiftActionOfferCancel(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _3 = parseString(reader)
            }
            var _4: Int64?
            if Int(_1 ?? 0) & Int(1 << 1) != 0 {
                _4 = reader.readInt64()
            }
            var _5: Int64?
            _5 = reader.readInt64()
            var _6: Int64?
            if Int(_1 ?? 0) & Int(1 << 2) != 0 {
                _6 = reader.readInt64()
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 1) == 0) || _4 != nil
            let _c5 = _5 != nil
            let _c6 = (Int(_1 ?? 0) & Int(1 << 2) == 0) || _6 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 && _c6 {
                return Api.WalletOnchainGiftAction.walletOnchainGiftActionOfferCancel(Cons_walletOnchainGiftActionOfferCancel(flags: _1!, offerAddress: _2!, counterpartyAddress: _3, price: _4, refundAmount: _5!, fine: _6))
            }
            else {
                return nil
            }
        }
        static func parse_walletOnchainGiftActionOfferCreate(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _3 = parseString(reader)
            }
            var _4: Int64?
            _4 = reader.readInt64()
            var _5: Int64?
            _5 = reader.readInt64()
            var _6: Int64?
            _6 = reader.readInt64()
            var _7: Int32?
            if Int(_1 ?? 0) & Int(1 << 1) != 0 {
                _7 = reader.readInt32()
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _3 != nil
            let _c4 = _4 != nil
            let _c5 = _5 != nil
            let _c6 = _6 != nil
            let _c7 = (Int(_1 ?? 0) & Int(1 << 1) == 0) || _7 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 && _c6 && _c7 {
                return Api.WalletOnchainGiftAction.walletOnchainGiftActionOfferCreate(Cons_walletOnchainGiftActionOfferCreate(flags: _1!, offerAddress: _2!, counterpartyAddress: _3, price: _4!, amount: _5!, serviceFee: _6!, expiresAt: _7))
            }
            else {
                return nil
            }
        }
        static func parse_walletOnchainGiftActionOfferDecline(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _3 = parseString(reader)
            }
            var _4: Int64?
            if Int(_1 ?? 0) & Int(1 << 1) != 0 {
                _4 = reader.readInt64()
            }
            var _5: Int64?
            _5 = reader.readInt64()
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 1) == 0) || _4 != nil
            let _c5 = _5 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 {
                return Api.WalletOnchainGiftAction.walletOnchainGiftActionOfferDecline(Cons_walletOnchainGiftActionOfferDecline(flags: _1!, offerAddress: _2!, counterpartyAddress: _3, price: _4, refundAmount: _5!))
            }
            else {
                return nil
            }
        }
        static func parse_walletOnchainGiftActionOfferExpire(_ reader: BufferReader) -> WalletOnchainGiftAction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _3 = parseString(reader)
            }
            var _4: Int64?
            if Int(_1 ?? 0) & Int(1 << 1) != 0 {
                _4 = reader.readInt64()
            }
            var _5: Int64?
            _5 = reader.readInt64()
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 1) == 0) || _4 != nil
            let _c5 = _5 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 {
                return Api.WalletOnchainGiftAction.walletOnchainGiftActionOfferExpire(Cons_walletOnchainGiftActionOfferExpire(flags: _1!, offerAddress: _2!, counterpartyAddress: _3, price: _4, refundAmount: _5!))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WalletStakingAction: TypeConstructorDescription {
        case walletStakingActionDeposit
        case walletStakingActionWithdraw
        case walletStakingActionWithdrawPending

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .walletStakingActionDeposit:
                if boxed {
                    buffer.appendInt32(1438248251)
                }
                break
            case .walletStakingActionWithdraw:
                if boxed {
                    buffer.appendInt32(253279603)
                }
                break
            case .walletStakingActionWithdrawPending:
                if boxed {
                    buffer.appendInt32(887385256)
                }
                break
            }
        }

        static func parse_walletStakingActionDeposit(_ reader: BufferReader) -> WalletStakingAction? {
            return Api.WalletStakingAction.walletStakingActionDeposit
        }
        static func parse_walletStakingActionWithdraw(_ reader: BufferReader) -> WalletStakingAction? {
            return Api.WalletStakingAction.walletStakingActionWithdraw
        }
        static func parse_walletStakingActionWithdrawPending(_ reader: BufferReader) -> WalletStakingAction? {
            return Api.WalletStakingAction.walletStakingActionWithdrawPending
        }
    }
}
extension Api {
    enum WalletState: TypeConstructorDescription {
        class Cons_walletState: TypeConstructorDescription {
            var flags: Int32
            var address: String
            var publicKey: Buffer
            var balance: Int64
            init(flags: Int32, address: String, publicKey: Buffer, balance: Int64) {
                self.flags = flags
                self.address = address
                self.publicKey = publicKey
                self.balance = balance
            }
        }
        class Cons_walletStateEmpty: TypeConstructorDescription {
            var flags: Int32
            init(flags: Int32) {
                self.flags = flags
            }
        }
        case walletState(Cons_walletState)
        case walletStateEmpty(Cons_walletStateEmpty)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .walletState(let _data):
                if boxed {
                    buffer.appendInt32(-1782238101)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.address, buffer: buffer, boxed: false)
                serializeBytes(_data.publicKey, buffer: buffer, boxed: false)
                serializeInt64(_data.balance, buffer: buffer, boxed: false)
                break
            case .walletStateEmpty(let _data):
                if boxed {
                    buffer.appendInt32(-1665551636)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                break
            }
        }

        static func parse_walletState(_ reader: BufferReader) -> WalletState? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: Buffer?
            _3 = parseBytes(reader)
            var _4: Int64?
            _4 = reader.readInt64()
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            if _c1 && _c2 && _c3 && _c4 {
                return Api.WalletState.walletState(Cons_walletState(flags: _1!, address: _2!, publicKey: _3!, balance: _4!))
            }
            else {
                return nil
            }
        }
        static func parse_walletStateEmpty(_ reader: BufferReader) -> WalletState? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.WalletState.walletStateEmpty(Cons_walletStateEmpty(flags: _1!))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WalletTransaction: TypeConstructorDescription {
        class Cons_walletTransaction: TypeConstructorDescription {
            var flags: Int32
            var id: String
            var amount: Int64
            var fee: Int64
            var date: Int32
            var peer: Api.WalletTransactionPeer
            var comment: String?
            var txHash: String?
            var nft: Api.wallet.NftItem?
            init(flags: Int32, id: String, amount: Int64, fee: Int64, date: Int32, peer: Api.WalletTransactionPeer, comment: String?, txHash: String?, nft: Api.wallet.NftItem?) {
                self.flags = flags
                self.id = id
                self.amount = amount
                self.fee = fee
                self.date = date
                self.peer = peer
                self.comment = comment
                self.txHash = txHash
                self.nft = nft
            }
        }
        case walletTransaction(Cons_walletTransaction)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .walletTransaction(let _data):
                if boxed {
                    buffer.appendInt32(-1792163517)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.id, buffer: buffer, boxed: false)
                serializeInt64(_data.amount, buffer: buffer, boxed: false)
                serializeInt64(_data.fee, buffer: buffer, boxed: false)
                serializeInt32(_data.date, buffer: buffer, boxed: false)
                _data.peer.serialize(buffer, true)
                if Int(_data.flags) & Int(1 << 3) != 0 {
                    serializeString(_data.comment!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 4) != 0 {
                    serializeString(_data.txHash!, buffer: buffer, boxed: false)
                }
                if Int(_data.flags) & Int(1 << 7) != 0 {
                    _data.nft!.serialize(buffer, true)
                }
                break
            }
        }

        static func parse_walletTransaction(_ reader: BufferReader) -> WalletTransaction? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: Int64?
            _3 = reader.readInt64()
            var _4: Int64?
            _4 = reader.readInt64()
            var _5: Int32?
            _5 = reader.readInt32()
            var _6: Api.WalletTransactionPeer?
            if let signature = reader.readInt32() {
                _6 = Api.parse(reader, signature: signature) as? Api.WalletTransactionPeer
            }
            var _7: String?
            if Int(_1 ?? 0) & Int(1 << 3) != 0 {
                _7 = parseString(reader)
            }
            var _8: String?
            if Int(_1 ?? 0) & Int(1 << 4) != 0 {
                _8 = parseString(reader)
            }
            var _9: Api.wallet.NftItem?
            if Int(_1 ?? 0) & Int(1 << 7) != 0 {
                if let signature = reader.readInt32() {
                    _9 = Api.parse(reader, signature: signature) as? Api.wallet.NftItem
                }
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            let _c5 = _5 != nil
            let _c6 = _6 != nil
            let _c7 = (Int(_1 ?? 0) & Int(1 << 3) == 0) || _7 != nil
            let _c8 = (Int(_1 ?? 0) & Int(1 << 4) == 0) || _8 != nil
            let _c9 = (Int(_1 ?? 0) & Int(1 << 7) == 0) || _9 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 && _c6 && _c7 && _c8 && _c9 {
                return Api.WalletTransaction.walletTransaction(Cons_walletTransaction(flags: _1!, id: _2!, amount: _3!, fee: _4!, date: _5!, peer: _6!, comment: _7, txHash: _8, nft: _9))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WalletTransactionPeer: TypeConstructorDescription {
        class Cons_walletTransactionPeerAddress: TypeConstructorDescription {
            var flags: Int32
            var address: String
            var domain: String?
            init(flags: Int32, address: String, domain: String?) {
                self.flags = flags
                self.address = address
                self.domain = domain
            }
        }
        class Cons_walletTransactionPeerChannel: TypeConstructorDescription {
            var flags: Int32
            var channelId: Int64
            var address: String
            var domain: String?
            init(flags: Int32, channelId: Int64, address: String, domain: String?) {
                self.flags = flags
                self.channelId = channelId
                self.address = address
                self.domain = domain
            }
        }
        class Cons_walletTransactionPeerOnchainGift: TypeConstructorDescription {
            var action: Api.WalletOnchainGiftAction
            init(action: Api.WalletOnchainGiftAction) {
                self.action = action
            }
        }
        class Cons_walletTransactionPeerOnramp: TypeConstructorDescription {
            var flags: Int32
            var address: String
            var domain: String?
            var providerName: String
            init(flags: Int32, address: String, domain: String?, providerName: String) {
                self.flags = flags
                self.address = address
                self.domain = domain
                self.providerName = providerName
            }
        }
        class Cons_walletTransactionPeerStaking: TypeConstructorDescription {
            var action: Api.WalletStakingAction
            init(action: Api.WalletStakingAction) {
                self.action = action
            }
        }
        class Cons_walletTransactionPeerTelegramGift: TypeConstructorDescription {
            var flags: Int32
            init(flags: Int32) {
                self.flags = flags
            }
        }
        class Cons_walletTransactionPeerUser: TypeConstructorDescription {
            var flags: Int32
            var userId: Int64
            var address: String
            var domain: String?
            init(flags: Int32, userId: Int64, address: String, domain: String?) {
                self.flags = flags
                self.userId = userId
                self.address = address
                self.domain = domain
            }
        }
        case walletTransactionPeerAddress(Cons_walletTransactionPeerAddress)
        case walletTransactionPeerChannel(Cons_walletTransactionPeerChannel)
        case walletTransactionPeerOnchainGift(Cons_walletTransactionPeerOnchainGift)
        case walletTransactionPeerOnramp(Cons_walletTransactionPeerOnramp)
        case walletTransactionPeerStaking(Cons_walletTransactionPeerStaking)
        case walletTransactionPeerTelegramGift(Cons_walletTransactionPeerTelegramGift)
        case walletTransactionPeerUnsupported
        case walletTransactionPeerUser(Cons_walletTransactionPeerUser)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .walletTransactionPeerAddress(let _data):
                if boxed {
                    buffer.appendInt32(103596476)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.address, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.domain!, buffer: buffer, boxed: false)
                }
                break
            case .walletTransactionPeerChannel(let _data):
                if boxed {
                    buffer.appendInt32(1424428081)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeInt64(_data.channelId, buffer: buffer, boxed: false)
                serializeString(_data.address, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.domain!, buffer: buffer, boxed: false)
                }
                break
            case .walletTransactionPeerOnchainGift(let _data):
                if boxed {
                    buffer.appendInt32(1257549816)
                }
                _data.action.serialize(buffer, true)
                break
            case .walletTransactionPeerOnramp(let _data):
                if boxed {
                    buffer.appendInt32(-443213714)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.address, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.domain!, buffer: buffer, boxed: false)
                }
                serializeString(_data.providerName, buffer: buffer, boxed: false)
                break
            case .walletTransactionPeerStaking(let _data):
                if boxed {
                    buffer.appendInt32(-1619557385)
                }
                _data.action.serialize(buffer, true)
                break
            case .walletTransactionPeerTelegramGift(let _data):
                if boxed {
                    buffer.appendInt32(-193817447)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                break
            case .walletTransactionPeerUnsupported:
                if boxed {
                    buffer.appendInt32(1921772890)
                }
                break
            case .walletTransactionPeerUser(let _data):
                if boxed {
                    buffer.appendInt32(-722833299)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeInt64(_data.userId, buffer: buffer, boxed: false)
                serializeString(_data.address, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeString(_data.domain!, buffer: buffer, boxed: false)
                }
                break
            }
        }

        static func parse_walletTransactionPeerAddress(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _3 = parseString(reader)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _3 != nil
            if _c1 && _c2 && _c3 {
                return Api.WalletTransactionPeer.walletTransactionPeerAddress(Cons_walletTransactionPeerAddress(flags: _1!, address: _2!, domain: _3))
            }
            else {
                return nil
            }
        }
        static func parse_walletTransactionPeerChannel(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: Int64?
            _2 = reader.readInt64()
            var _3: String?
            _3 = parseString(reader)
            var _4: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _4 = parseString(reader)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _4 != nil
            if _c1 && _c2 && _c3 && _c4 {
                return Api.WalletTransactionPeer.walletTransactionPeerChannel(Cons_walletTransactionPeerChannel(flags: _1!, channelId: _2!, address: _3!, domain: _4))
            }
            else {
                return nil
            }
        }
        static func parse_walletTransactionPeerOnchainGift(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Api.WalletOnchainGiftAction?
            if let signature = reader.readInt32() {
                _1 = Api.parse(reader, signature: signature) as? Api.WalletOnchainGiftAction
            }
            let _c1 = _1 != nil
            if _c1 {
                return Api.WalletTransactionPeer.walletTransactionPeerOnchainGift(Cons_walletTransactionPeerOnchainGift(action: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_walletTransactionPeerOnramp(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _3 = parseString(reader)
            }
            var _4: String?
            _4 = parseString(reader)
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _3 != nil
            let _c4 = _4 != nil
            if _c1 && _c2 && _c3 && _c4 {
                return Api.WalletTransactionPeer.walletTransactionPeerOnramp(Cons_walletTransactionPeerOnramp(flags: _1!, address: _2!, domain: _3, providerName: _4!))
            }
            else {
                return nil
            }
        }
        static func parse_walletTransactionPeerStaking(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Api.WalletStakingAction?
            if let signature = reader.readInt32() {
                _1 = Api.parse(reader, signature: signature) as? Api.WalletStakingAction
            }
            let _c1 = _1 != nil
            if _c1 {
                return Api.WalletTransactionPeer.walletTransactionPeerStaking(Cons_walletTransactionPeerStaking(action: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_walletTransactionPeerTelegramGift(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Int32?
            _1 = reader.readInt32()
            let _c1 = _1 != nil
            if _c1 {
                return Api.WalletTransactionPeer.walletTransactionPeerTelegramGift(Cons_walletTransactionPeerTelegramGift(flags: _1!))
            }
            else {
                return nil
            }
        }
        static func parse_walletTransactionPeerUnsupported(_ reader: BufferReader) -> WalletTransactionPeer? {
            return Api.WalletTransactionPeer.walletTransactionPeerUnsupported
        }
        static func parse_walletTransactionPeerUser(_ reader: BufferReader) -> WalletTransactionPeer? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: Int64?
            _2 = reader.readInt64()
            var _3: String?
            _3 = parseString(reader)
            var _4: String?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _4 = parseString(reader)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _4 != nil
            if _c1 && _c2 && _c3 && _c4 {
                return Api.WalletTransactionPeer.walletTransactionPeerUser(Cons_walletTransactionPeerUser(flags: _1!, userId: _2!, address: _3!, domain: _4))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WebDocument: TypeConstructorDescription {
        class Cons_webDocument: TypeConstructorDescription {
            var url: String
            var accessHash: Int64
            var size: Int32
            var mimeType: String
            var attributes: [Api.DocumentAttribute]
            init(url: String, accessHash: Int64, size: Int32, mimeType: String, attributes: [Api.DocumentAttribute]) {
                self.url = url
                self.accessHash = accessHash
                self.size = size
                self.mimeType = mimeType
                self.attributes = attributes
            }
        }
        class Cons_webDocumentNoProxy: TypeConstructorDescription {
            var url: String
            var size: Int32
            var mimeType: String
            var attributes: [Api.DocumentAttribute]
            init(url: String, size: Int32, mimeType: String, attributes: [Api.DocumentAttribute]) {
                self.url = url
                self.size = size
                self.mimeType = mimeType
                self.attributes = attributes
            }
        }
        case webDocument(Cons_webDocument)
        case webDocumentNoProxy(Cons_webDocumentNoProxy)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .webDocument(let _data):
                if boxed {
                    buffer.appendInt32(475467473)
                }
                serializeString(_data.url, buffer: buffer, boxed: false)
                serializeInt64(_data.accessHash, buffer: buffer, boxed: false)
                serializeInt32(_data.size, buffer: buffer, boxed: false)
                serializeString(_data.mimeType, buffer: buffer, boxed: false)
                buffer.appendInt32(481674261)
                buffer.appendInt32(Int32(_data.attributes.count))
                for item in _data.attributes {
                    item.serialize(buffer, true)
                }
                break
            case .webDocumentNoProxy(let _data):
                if boxed {
                    buffer.appendInt32(-104284986)
                }
                serializeString(_data.url, buffer: buffer, boxed: false)
                serializeInt32(_data.size, buffer: buffer, boxed: false)
                serializeString(_data.mimeType, buffer: buffer, boxed: false)
                buffer.appendInt32(481674261)
                buffer.appendInt32(Int32(_data.attributes.count))
                for item in _data.attributes {
                    item.serialize(buffer, true)
                }
                break
            }
        }

        static func parse_webDocument(_ reader: BufferReader) -> WebDocument? {
            var _1: String?
            _1 = parseString(reader)
            var _2: Int64?
            _2 = reader.readInt64()
            var _3: Int32?
            _3 = reader.readInt32()
            var _4: String?
            _4 = parseString(reader)
            var _5: [Api.DocumentAttribute]?
            if let _ = reader.readInt32() {
                _5 = Api.parseVector(reader, elementSignature: 0, elementType: Api.DocumentAttribute.self)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            let _c5 = _5 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 {
                return Api.WebDocument.webDocument(Cons_webDocument(url: _1!, accessHash: _2!, size: _3!, mimeType: _4!, attributes: _5!))
            }
            else {
                return nil
            }
        }
        static func parse_webDocumentNoProxy(_ reader: BufferReader) -> WebDocument? {
            var _1: String?
            _1 = parseString(reader)
            var _2: Int32?
            _2 = reader.readInt32()
            var _3: String?
            _3 = parseString(reader)
            var _4: [Api.DocumentAttribute]?
            if let _ = reader.readInt32() {
                _4 = Api.parseVector(reader, elementSignature: 0, elementType: Api.DocumentAttribute.self)
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            if _c1 && _c2 && _c3 && _c4 {
                return Api.WebDocument.webDocumentNoProxy(Cons_webDocumentNoProxy(url: _1!, size: _2!, mimeType: _3!, attributes: _4!))
            }
            else {
                return nil
            }
        }
    }
}
extension Api {
    enum WebDomainException: TypeConstructorDescription {
        class Cons_webDomainException: TypeConstructorDescription {
            var flags: Int32
            var domain: String
            var url: String
            var title: String
            var favicon: Int64?
            init(flags: Int32, domain: String, url: String, title: String, favicon: Int64?) {
                self.flags = flags
                self.domain = domain
                self.url = url
                self.title = title
                self.favicon = favicon
            }
        }
        case webDomainException(Cons_webDomainException)

        func serialize(_ buffer: Buffer, _ boxed: Swift.Bool) {
            switch self {
            case .webDomainException(let _data):
                if boxed {
                    buffer.appendInt32(-1824741993)
                }
                serializeInt32(_data.flags, buffer: buffer, boxed: false)
                serializeString(_data.domain, buffer: buffer, boxed: false)
                serializeString(_data.url, buffer: buffer, boxed: false)
                serializeString(_data.title, buffer: buffer, boxed: false)
                if Int(_data.flags) & Int(1 << 0) != 0 {
                    serializeInt64(_data.favicon!, buffer: buffer, boxed: false)
                }
                break
            }
        }

        static func parse_webDomainException(_ reader: BufferReader) -> WebDomainException? {
            var _1: Int32?
            _1 = reader.readInt32()
            var _2: String?
            _2 = parseString(reader)
            var _3: String?
            _3 = parseString(reader)
            var _4: String?
            _4 = parseString(reader)
            var _5: Int64?
            if Int(_1 ?? 0) & Int(1 << 0) != 0 {
                _5 = reader.readInt64()
            }
            let _c1 = _1 != nil
            let _c2 = _2 != nil
            let _c3 = _3 != nil
            let _c4 = _4 != nil
            let _c5 = (Int(_1 ?? 0) & Int(1 << 0) == 0) || _5 != nil
            if _c1 && _c2 && _c3 && _c4 && _c5 {
                return Api.WebDomainException.webDomainException(Cons_webDomainException(flags: _1!, domain: _2!, url: _3!, title: _4!, favicon: _5))
            }
            else {
                return nil
            }
        }
    }
}
