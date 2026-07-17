import Foundation

struct ThebanData {

    // MARK: - Alphabet (26 letters, A–Z)
    static let alphabet: [ThebanLetter] = [
        ThebanLetter(latin: "A", note: "First letter of the cipher.",                       noteJa: "暗号の最初の文字。"),
        ThebanLetter(latin: "B", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "C", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "D", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "E", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "F", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "G", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "H", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "I", note: "In Agrippa's 1533 table, I and J share one glyph.",  noteJa: "アグリッパの1533年の表では I と J は同じ字形。"),
        ThebanLetter(latin: "J", note: "Historically written with the same glyph as I.",     noteJa: "歴史的には I と同じ字形で記された。"),
        ThebanLetter(latin: "K", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "L", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "M", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "N", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "O", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "P", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "Q", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "R", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "S", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "T", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "U", note: "In older tables U, V and W were treated as one.",    noteJa: "古い表では U・V・W は一つとして扱われた。"),
        ThebanLetter(latin: "V", note: "Historically shared its glyph with U and W.",        noteJa: "歴史的に U・W と字形を共有した。"),
        ThebanLetter(latin: "W", note: "A later addition; once written as double-U/V.",      noteJa: "後世の追加。かつては U/V を重ねて記した。"),
        ThebanLetter(latin: "X", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "Y", note: "",                                                   noteJa: ""),
        ThebanLetter(latin: "Z", note: "Final glyph, followed by the sentence-end mark.",    noteJa: "最後の字形。文末記号が続く。"),
    ]

    // MARK: - Charms (preset phrases)
    static let charms: [Charm] = [
        Charm(text: "BLESSED BE",       titleJa: "祝福あれ",         meaning: "A traditional witches' blessing and greeting.",        meaningJa: "魔女の伝統的な祝福・挨拶。"),
        Charm(text: "SO MOTE IT BE",    titleJa: "かくあれかし",     meaning: "Ritual closing meaning 'so it must be'.",              meaningJa: "儀式を結ぶ言葉。「そうあるべし」。"),
        Charm(text: "MERRY MEET",       titleJa: "よき出会いを",     meaning: "A greeting when gathering.",                           meaningJa: "集うときの挨拶。"),
        Charm(text: "MERRY PART",       titleJa: "よき別れを",       meaning: "A farewell when parting.",                             meaningJa: "別れるときの挨拶。"),
        Charm(text: "HARM NONE",        titleJa: "何者も傷つけぬ",   meaning: "The heart of the Wiccan Rede.",                        meaningJa: "ウィッカン・リードの核心。"),
        Charm(text: "PROTECT",          titleJa: "守護",             meaning: "Inscribed for protection.",                            meaningJa: "護りのために記す。"),
        Charm(text: "LOVE",             titleJa: "愛",               meaning: "For love and affection.",                              meaningJa: "愛と親愛のために。"),
        Charm(text: "PEACE",            titleJa: "平安",             meaning: "For calm and peace.",                                  meaningJa: "穏やかさと平安のために。"),
        Charm(text: "STRENGTH",         titleJa: "力",               meaning: "For courage and inner strength.",                      meaningJa: "勇気と内なる力のために。"),
        Charm(text: "HEALING",          titleJa: "癒やし",           meaning: "For recovery and health.",                             meaningJa: "回復と健康のために。"),
        Charm(text: "PROSPERITY",       titleJa: "繁栄",             meaning: "For abundance and fortune.",                           meaningJa: "豊かさと幸運のために。"),
        Charm(text: "MOON",             titleJa: "月",               meaning: "Sacred to lunar workings.",                            meaningJa: "月の儀式に捧げる。"),
        Charm(text: "COURAGE",          titleJa: "勇気",             meaning: "To steel the heart.",                                  meaningJa: "心を奮い立たせる。"),
        Charm(text: "BANISH",           titleJa: "退散",             meaning: "To drive away the unwanted.",                          meaningJa: "望まぬものを遠ざける。"),
        Charm(text: "BOOK OF SHADOWS",  titleJa: "影の書",           meaning: "A witch's private book of rites.",                     meaningJa: "魔女の私的な儀式の書。"),
    ]

    // MARK: - Grimoire (history & lore)
    static let grimoire: [GrimoireEntry] = [
        GrimoireEntry(
            titleJa: "テーバン文字とは",
            title: "What Is the Theban Script",
            bodyJa: "テーバン文字は「魔女のアルファベット」とも呼ばれる、ラテン文字を一対一で置き換える換字文字です。独自の言語ではなく、英語などの文をそのまま別の字形で書き写すための暗号として使われてきました。",
            body: "The Theban script, also called the Witches' Alphabet, is a one-to-one substitution cipher for the Latin alphabet. It is not a language of its own; it is a way to rewrite ordinary words in secret letterforms."
        ),
        GrimoireEntry(
            titleJa: "『ポリグラフィア』1518年",
            title: "Polygraphia, 1518",
            bodyJa: "この文字が初めて記録に現れるのは、修道院長ヨハネス・トリテミウスの著作とされます。彼はこの書法を、伝説上の人物「テーベのホノリウス」に帰しました。",
            body: "The earliest record of the script is attributed to the abbot Johannes Trithemius. He ascribed the letters to the legendary figure Honorius of Thebes, giving the alphabet its name."
        ),
        GrimoireEntry(
            titleJa: "アグリッパの表 1533年",
            title: "Agrippa's Table, 1533",
            bodyJa: "ハインリヒ・コルネリウス・アグリッパが『オカルト哲学三書』でこの文字表を広めました。当時の表では I と J、U と V が同じ字形を共有していました。",
            body: "Heinrich Cornelius Agrippa popularised the letter table in his Three Books of Occult Philosophy. In that table, I and J, and U and V, shared the same glyphs."
        ),
        GrimoireEntry(
            titleJa: "影の書での使用",
            title: "Use in the Book of Shadows",
            bodyJa: "20世紀のウィッカ復興以降、テーバン文字は「影の書」に呪文やしるしを人目から隠して記すために好んで用いられるようになりました。",
            body: "Since the twentieth-century Wiccan revival, the Theban script has been favoured for writing spells and marks in the Book of Shadows, hidden from casual eyes."
        ),
        GrimoireEntry(
            titleJa: "使い方",
            title: "How to Use It",
            bodyJa: "「記す」タブに英語やローマ字を入力すると、リアルタイムでテーバン文字に変換されます。護符の言葉を選んで、そのまま書き写すこともできます。文末には終止符を添えるのが習わしです。",
            body: "Type English or romanised text in the Write tab to see it rendered in Theban in real time. You may also pick a charm phrase to copy directly. A sentence-end mark traditionally closes a line."
        ),
    ]

    // MARK: - Transliteration helper
    // The Theban font maps A–Z, so we only need to normalise case for display.
    static func toTheban(_ input: String) -> String {
        input.uppercased()
    }
}
