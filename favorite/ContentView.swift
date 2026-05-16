import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack { HomePage() }
                .tabItem { Text("ホーム") }

            NavigationStack { HistoryPage() }
                .tabItem { Text("歴史") }

            NavigationStack { RulesPage() }
                .tabItem { Text("ルール") }

            NavigationStack { TournamentRankPage() }
                .tabItem { Text("大会・段位") }

            NavigationStack { HassetsuGuidePage() }
                .tabItem { Text("射法八節") }
        }
        .tint(Color(red: 0.43, green: 0.11, blue: 0.12))
    }
}

private struct KyudoBackground<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.99, green: 0.97, blue: 0.92),
                    Color(red: 0.90, green: 0.82, blue: 0.68)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color(red: 0.56, green: 0.14, blue: 0.15).opacity(0.14))
                .frame(width: 280, height: 280)
                .offset(x: 150, y: -320)

            Circle()
                .fill(Color(red: 0.75, green: 0.61, blue: 0.40).opacity(0.16))
                .frame(width: 220, height: 220)
                .offset(x: -170, y: 340)

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    content
                }
                .padding(20)
            }
        }
    }
}

private struct SectionCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            content
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white.opacity(0.78))
        )
    }
}

private struct SectionTitle: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.custom("Hiragino Mincho ProN", size: 24))
            .fontWeight(.bold)
            .foregroundStyle(Color(red: 0.28, green: 0.18, blue: 0.14))
    }
}

private struct HassetsuItem: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let easyTip: String
}

private let hassetsuItems: [HassetsuItem] = [
    .init(name: "足踏み", description: "まず足をひらいて、体がぶれにくい土台を作ります。", easyTip: "肩幅より少し広めを目安にすると安定します。"),
    .init(name: "胴造り", description: "背すじをのばして、力みのないまっすぐな姿勢を作ります。", easyTip: "胸を張りすぎず、首と肩を楽にします。"),
    .init(name: "弓構え", description: "矢をつがえて、これから引くための準備を整えます。", easyTip: "手先だけで握らず、やさしく持つのがコツです。"),
    .init(name: "打起こし", description: "弓を静かに持ち上げて、引き始める姿勢に入ります。", easyTip: "急に上げず、ゆっくり同じ速さで。"),
    .init(name: "引分け", description: "左右にバランスよく引き分けて、体を大きく開きます。", easyTip: "腕だけでなく背中も使う意識が大切です。"),
    .init(name: "会", description: "引ききった状態を保ち、狙いと呼吸を整える時間です。", easyTip: "止まるというより、内側に伸び続ける感覚です。"),
    .init(name: "離れ", description: "たまった力が自然にほどけて、矢がまっすぐ飛び出します。", easyTip: "無理に放そうとせず、自然に出るのを待ちます。"),
    .init(name: "残心", description: "矢を放った後も姿勢と気持ちを保ち、最後まで射を終えます。", easyTip: "当たったかどうかより、最後の形を大切にします。")
]

private struct HomePage: View {
    var body: some View {
        KyudoBackground {
            VStack(alignment: .leading, spacing: 12) {
                Text("弦のひびき")
                    .font(.custom("Hiragino Mincho ProN", size: 42))
                    .fontWeight(.bold)
                    .foregroundStyle(Color(red: 0.30, green: 0.16, blue: 0.14))

                Text("はじめての弓道ガイド")
                    .font(.custom("Hiragino Mincho ProN", size: 22))
                    .foregroundStyle(Color(red: 0.45, green: 0.25, blue: 0.20))

                Text("ゆっくり読めば、弓道の『流れ』と『楽しさ』がわかる入門アプリです。")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(.secondary)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.white.opacity(0.82), Color(red: 0.96, green: 0.88, blue: 0.78).opacity(0.82)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )

            SectionTitle(text: "弓道ってどんなもの？")

            SectionCard {
                Text("弓道は、ただ当てるだけの競技ではありません。")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("姿勢、呼吸、礼儀、心の落ち着きまでふくめて『よい射』を目指す武道です。")
            }

            SectionCard {
                Text("このアプリで分かること")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("・弓道の歴史\n・試合の基本ルール\n・大会と段位\n・射法八節（8つの動作）")
                    .font(.system(size: 15))
            }

            SectionCard {
                Text("まずはここから")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("『射法八節』タブを見ると、弓道の一連の動きがやさしく理解できます。")
            }
        }
        .navigationTitle("ホーム")
    }
}

private struct HistoryPage: View {
    var body: some View {
        KyudoBackground {
            SectionTitle(text: "弓道の歴史")

            SectionCard {
                Text("昔の弓")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("もともとは狩りや戦いで使われていました。")
            }

            SectionCard {
                Text("武士の時代")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("武士の大切な技として弓術が発展し、多くの流派が生まれました。")
            }

            SectionCard {
                Text("流派（りゅうは）って？")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("先生から弟子へ受けつがれる教え方の『家系』のようなものです。")
            }

            SectionCard {
                Text("代表的な流れ")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("日置流（へきりゅう）や小笠原流（おがさわらりゅう）が有名です。")
            }

            SectionCard {
                Text("印西派（いんさいは）")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("日置流の中の一派で、地域や道場ごとに大切に受けつがれています。")
            }

            SectionCard {
                Text("今の弓道")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("今は武道として、礼儀や心の成長も重視しながら全国で親しまれています。")
            }
        }
        .navigationTitle("歴史")
    }
}

private struct RulesPage: View {
    var body: some View {
        KyudoBackground {
            SectionTitle(text: "試合の基本ルール")

            SectionCard {
                Text("何人で立つの？")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("よくある形は3人立ち、または5人立ちです。")
            }

            SectionCard {
                Text("1人で何本うつの？")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("基本は4本（4射）。大会によっては複数回行い、合計本数で競います。")
            }

            SectionCard {
                Text("どこに当たっても同じ？")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("近的競技では、的の中なら1本は1本。真ん中でも端でも同じ『1中』です。")
            }

            SectionCard {
                Text("引き分けはある？")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("同じ中り数なら、追加の勝負（射詰や遠近）で順位を決めるのが一般的です。")
            }

            SectionCard {
                Text("当たり以外で大事なこと")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("姿勢、礼儀、落ち着き、安全への配慮も、弓道ではとても大切です。")
            }
        }
        .navigationTitle("ルール")
    }
}

private struct TournamentRankPage: View {
    var body: some View {
        KyudoBackground {
            SectionTitle(text: "主な大会")

            SectionCard {
                Text("全日本弓道選手権大会")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("全国の代表が集まる大きな大会です。")
            }

            SectionCard {
                Text("国民スポーツ大会")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("都道府県ごとの代表で競う、総合スポーツ大会です。")
            }

            SectionCard {
                Text("インターハイ（高校総体）")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("高校生の全国大会。予選を勝ち抜いた選手が出場します。")
            }

            SectionTitle(text: "段位（だんい）")

            SectionCard {
                Text("級位")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("5級〜1級が一般的。はじめての人はここからスタートします。")
            }

            SectionCard {
                Text("段位")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("初段、二段、三段…と上がっていきます。制度上は十段まであります。")
            }

            SectionCard {
                Text("称号")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("高段位の先に、錬士・教士・範士という称号があります。")
            }
        }
        .navigationTitle("大会・段位")
    }
}

private struct HassetsuGuidePage: View {
    var body: some View {
        KyudoBackground {
            SectionTitle(text: "射法八節とは")

            SectionCard {
                Text("射法八節（しゃほうはっせつ）は、弓道の一連の動きを8つに分けた基本です。")
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                Text("初心者はこの8つを順番に覚えることで、きれいで安定した射に近づけます。")
            }

            ForEach(Array(hassetsuItems.enumerated()), id: \.element.id) { index, item in
                SectionCard {
                    Text("第\(index + 1)節  \(item.name)")
                        .font(.headline)
                        .foregroundStyle(Color(red: 0.43, green: 0.11, blue: 0.12))
                    Text(item.description)
                    Text("やさしく言うと: \(item.easyTip)")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Color(red: 0.30, green: 0.16, blue: 0.14))
                }
            }
        }
        .navigationTitle("射法八節")
    }
}

#Preview {
    ContentView()
}
