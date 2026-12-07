import SwiftUI
import Charts

// MARK: - 1. DATA MODELS & SAMPLE QUOTES
struct CandlePoint: Identifiable {
    let id = UUID()
    let day: Int
    let open: Double
    let close: Double
    let high: Double
    let low: Double
    let volume: Double
    let ma50: Double
    let ma200: Double
}

struct InstitutionalOwner: Identifiable {
    let id = UUID()
    let rank: Int
    let name: String
    let shares: String
    let pctOut: String
}

struct NewsItem: Identifiable {
    let id = UUID()
    let time: String
    let headline: String
    let source: String
}

struct StockProfile: Identifiable {
    let id = UUID()
    let symbol: String
    let name: String
    let currency: String
    let price: Double
    let change: Double
    let changePercent: Double
    let afterHoursPrice: Double
    let marketCap: String
    let volume: Double
    let avgVolume: Double
    let floatShares: String
    let insiderPct: Double
    let institutionPct: Double
    let topOwners: [InstitutionalOwner]
    let peRatio: String
    let revenue: String
    let profitMargin: String
    let news: [NewsItem]
    let candles: [CandlePoint]
    
    var liquidityRatio: Double {
        guard avgVolume > 0 else { return 1.0 }
        return volume / avgVolume
    }
    
    var isHighLiquidityAlert: Bool {
        liquidityRatio >= 1.5
    }
}

class TerminalStore: ObservableObject {
    @Published var stocks: [StockProfile] = []
    @Published var selectedSymbol: String = "0700.HK"
    @Published var searchQuery: String = ""
    
    var currentStock: StockProfile {
        stocks.first(where: { $0.symbol.uppercased() == selectedSymbol.uppercased() }) ?? stocks[0]
    }
    
    init() {
        loadSampleData()
    }
    
    func selectTicker(_ input: String) {
        let cleaned = input.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if stocks.contains(where: { $0.symbol == cleaned }) {
            selectedSymbol = cleaned
            searchQuery = ""
        }
    }
    
    private func loadSampleData() {
        let tencent = StockProfile(
            symbol: "0700.HK",
            name: "TENCENT HOLDINGS LTD",
            currency: "HK$",
            price: 339.20,
            change: 4.80,
            changePercent: 1.44,
            afterHoursPrice: 340.10,
            marketCap: "3.18T",
            volume: 21.71,
            avgVolume: 14.20,
            floatShares: "6.42B",
            insiderPct: 8.65,
            institutionPct: 54.30,
            topOwners: [
                InstitutionalOwner(rank: 1, name: "Prosus N.V. (Naspers)", shares: "2.31B", pctOut: "24.8%"),
                InstitutionalOwner(rank: 2, name: "Vanguard Group Inc", shares: "342.1M", pctOut: "3.67%"),
                InstitutionalOwner(rank: 3, name: "BlackRock Inc.", shares: "318.9M", pctOut: "3.42%"),
                InstitutionalOwner(rank: 4, name: "Norges Bank Investment", shares: "145.2M", pctOut: "1.56%"),
                InstitutionalOwner(rank: 5, name: "Fidelity Management", shares: "112.4M", pctOut: "1.21%")
            ],
            peRatio: "18.4x",
            revenue: "634.8B",
            profitMargin: "24.8%",
            news: [
                NewsItem(time: "16:08", headline: "Tencent closes up 1.44% as gaming & AI cloud revenue momentum builds", source: "AAStocks"),
                NewsItem(time: "14:22", headline: "WeChat mini-program GMV posts double-digit YoY growth in Q4", source: "Reuters"),
                NewsItem(time: "11:05", headline: "Hang Seng Tech Index rallies led by 0700.HK institutional inflows", source: "HKEX Wire")
            ],
            candles: Self.generateMockCandles(basePrice: 330.0, finalClose: 339.20)
        )
        
        let nvda = StockProfile(
            symbol: "NVDA",
            name: "NVIDIA CORPORATION",
            currency: "$",
            price: 142.85,
            change: 6.40,
            changePercent: 4.69,
            afterHoursPrice: 143.50,
            marketCap: "3.49T",
            volume: 312.50,
            avgVolume: 125.00,
            floatShares: "23.50B",
            insiderPct: 4.12,
            institutionPct: 68.90,
            topOwners: [
                InstitutionalOwner(rank: 1, name: "Vanguard Group Inc", shares: "2.14B", pctOut: "8.73%"),
                InstitutionalOwner(rank: 2, name: "BlackRock Inc.", shares: "1.82B", pctOut: "7.42%"),
                InstitutionalOwner(rank: 3, name: "Fidelity Management", shares: "1.19B", pctOut: "4.85%"),
                InstitutionalOwner(rank: 4, name: "State Street Corp", shares: "940.0M", pctOut: "3.83%"),
                InstitutionalOwner(rank: 5, name: "Geode Capital Mgmt", shares: "510.2M", pctOut: "2.08%")
            ],
            peRatio: "46.2x",
            revenue: "113.3B",
            profitMargin: "55.0%",
            news: [
                NewsItem(time: "15:55", headline: "Hyperscaler AI cluster orders accelerate into Q1 delivery window", source: "Bloomberg"),
                NewsItem(time: "13:10", headline: "NVDA volume surges 2.5x 30-day average following supply chain note", source: "WSJ")
            ],
            candles: Self.generateMockCandles(basePrice: 132.0, finalClose: 142.85)
        )
        
        let aapl = StockProfile(
            symbol: "AAPL",
            name: "APPLE INC.",
            currency: "$",
            price: 228.40,
            change: -1.85,
            changePercent: -0.80,
            afterHoursPrice: 228.15,
            marketCap: "3.45T",
            volume: 41.20,
            avgVolume: 48.50,
            floatShares: "15.10B",
            insiderPct: 0.08,
            institutionPct: 61.40,
            topOwners: [
                InstitutionalOwner(rank: 1, name: "Vanguard Group Inc", shares: "1.32B", pctOut: "8.74%"),
                InstitutionalOwner(rank: 2, name: "BlackRock Inc.", shares: "1.05B", pctOut: "6.95%"),
                InstitutionalOwner(rank: 3, name: "Berkshire Hathaway", shares: "400.0M", pctOut: "2.65%"),
                InstitutionalOwner(rank: 4, name: "State Street Corp", shares: "580.1M", pctOut: "3.84%"),
                InstitutionalOwner(rank: 5, name: "Fidelity Management", shares: "345.0M", pctOut: "2.28%")
            ],
            peRatio: "34.8x",
            revenue: "391.0B",
            profitMargin: "26.4%",
            news: [
                NewsItem(time: "15:30", headline: "Services segment margin hits all-time record in latest filings", source: "Reuters"),
                NewsItem(time: "10:15", headline: "Supply chain checks indicate steady iPhone Pro demand in Asia", source: "Nikkei")
            ],
            candles: Self.generateMockCandles(basePrice: 232.0, finalClose: 228.40)
        )
        
        self.stocks = [tencent, nvda, aapl]
    }
    
    static func generateMockCandles(basePrice: Double, finalClose: Double) -> [CandlePoint] {
        var points: [CandlePoint] = []
        var current = basePrice
        for i in 1...25 {
            let delta = (i == 25) ? (finalClose - current) : Double.random(in: -2.2...2.6)
            let open = current
            let close = (i == 25) ? finalClose : max(1.0, current + delta)
            let high = max(open, close) + Double.random(in: 0.4...1.8)
            let low = min(open, close) - Double.random(in: 0.4...1.8)
            let vol = Double.random(in: 12.0...35.0)
            points.append(CandlePoint(day: i, open: open, close: close, high: high, low: low, volume: vol, ma50: close * 0.97, ma200: close * 0.91))
            current = close
        }
        return points
    }
}

// MARK: - 2. CANDLESTICK & VOLUME CHART PANEL
struct ChartPanelView: View {
    let stock: StockProfile
    let neonGreen = Color(red: 0.0, green: 0.95, blue: 0.4)
    let brightRed = Color(red: 1.0, green: 0.22, blue: 0.22)
    let amber = Color(red: 1.0, green: 0.6, blue: 0.0)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("INTERACTIVE PRICE & VOLUME [CANDLESTICK]")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundColor(amber)
                Spacer()
                HStack(spacing: 12) {
                    Label("50D MA", systemImage: "line.diagonal").foregroundColor(.cyan)
                    Label("200D MA", systemImage: "line.diagonal").foregroundColor(.purple)
                }
                .font(.system(size: 10, weight: .semibold, design: .monospaced))
            }
            
            Chart(stock.candles) { item in
                let barColor = item.close >= item.open ? neonGreen : brightRed
                RuleMark(x: .value("Day", item.day), yStart: .value("Low", item.low), yEnd: .value("High", item.high))
                    .foregroundStyle(barColor)
                    .lineStyle(StrokeStyle(lineWidth: 1))
                BarMark(x: .value("Day", item.day), yStart: .value("Open", item.open), yEnd: .value("Close", item.close), width: .fixed(7))
                    .foregroundStyle(barColor)
                LineMark(x: .value("Day", item.day), y: .value("50D MA", item.ma50))
                    .foregroundStyle(.cyan)
                    .lineStyle(StrokeStyle(lineWidth: 1.5))
                LineMark(x: .value("Day", item.day), y: .value("200D MA", item.ma200))
                    .foregroundStyle(.purple)
                    .lineStyle(StrokeStyle(lineWidth: 1.5))
            }
            .chartYScale(domain: .automatic(includesZero: false))
            .chartXAxis(.hidden)
            .chartYAxis {
                AxisMarks(position: .trailing) { _ in
                    AxisGridLine().foregroundStyle(Color.white.opacity(0.12))
                    AxisValueLabel().foregroundStyle(Color.gray)
                }
            }
            .frame(minHeight: 190)
            
            Chart(stock.candles) { item in
                let isGain = item.close >= item.open
