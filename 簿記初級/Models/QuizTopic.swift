import Foundation

enum QuizTopic: CaseIterable, Identifiable {
    case bookkeepingSet01
    case bookkeepingSet02
    case bookkeepingSet03
    case bookkeepingSet04
    case bookkeepingSet05
    case bookkeepingSet06
    case bookkeepingSet07
    case bookkeepingSet08
    case bookkeepingSet09
    case bookkeepingSet10
    case bookkeepingCalc
    case keigo
    case bunpo
    case goi
    case imi
    case hyoki
    
    var id: String { category }
    
    var title: String { meta.title }
    var category: String { meta.category }
    var fileName: String { meta.fileName }
    
    private var meta: (title: String, category: String, fileName: String) {
        switch self {
        case .bookkeepingSet01:
            return ("簿記セット01（第1問-第10問）", "bookkeeping_set_01", "questions_bookkeeping")
        case .bookkeepingSet02:
            return ("簿記セット02（第11問-第20問）", "bookkeeping_set_02", "questions_bookkeeping")
        case .bookkeepingSet03:
            return ("簿記セット03（第21問-第30問）", "bookkeeping_set_03", "questions_bookkeeping")
        case .bookkeepingSet04:
            return ("簿記セット04（第31問-第40問）", "bookkeeping_set_04", "questions_bookkeeping")
        case .bookkeepingSet05:
            return ("簿記セット05（第41問-第50問）", "bookkeeping_set_05", "questions_bookkeeping")
        case .bookkeepingSet06:
            return ("簿記セット06（第51問-第60問）", "bookkeeping_set_06", "questions_bookkeeping")
        case .bookkeepingSet07:
            return ("簿記セット07（第61問-第70問）", "bookkeeping_set_07", "questions_bookkeeping")
        case .bookkeepingSet08:
            return ("簿記セット08（第71問-第80問）", "bookkeeping_set_08", "questions_bookkeeping")
        case .bookkeepingSet09:
            return ("簿記セット09（第81問-第90問）", "bookkeeping_set_09", "questions_bookkeeping")
        case .bookkeepingSet10:
            return ("簿記セット10（第91問-第100問）", "bookkeeping_set_10", "questions_bookkeeping")
        case .bookkeepingCalc:
            return ("計算問題セット", "bookkeeping_calc", "questions_bookkeeping")
        case .keigo:
            return ("敬語", "敬語", "questions_ja3")
        case .bunpo:
            return ("文法", "文法", "questions_ja3")
        case .goi:
            return ("語彙", "語彙", "questions_ja3")
        case .imi:
            return ("意味", "意味", "questions_ja3")
        case .hyoki:
            return ("表記", "表記", "questions_ja3")
        }
    }
    
    var isBookkeeping: Bool {
        switch self {
        case .bookkeepingSet01,
             .bookkeepingSet02,
             .bookkeepingSet03,
             .bookkeepingSet04,
             .bookkeepingSet05,
             .bookkeepingSet06,
             .bookkeepingSet07,
             .bookkeepingSet08,
             .bookkeepingSet09,
             .bookkeepingSet10,
             .bookkeepingCalc:
            return true
        default:
            return false
        }
    }
}
