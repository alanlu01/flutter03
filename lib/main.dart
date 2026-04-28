import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class AiCompany {
  const AiCompany({
    required this.ticker,
    required this.name,
    required this.category,
    required this.summary,
    required this.detail,
    required this.highlights,
    required this.icon,
    required this.color,
  });

  final String ticker;
  final String name;
  final String category;
  final String summary;
  final String detail;
  final List<String> highlights;
  final IconData icon;
  final Color color;
}

class AiTheme {
  const AiTheme({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
}

const List<AiCompany> aiCompanies = [
  AiCompany(
    ticker: 'NVDA',
    name: 'NVIDIA',
    category: 'GPU / Rubin / CUDA / Agentic AI',
    summary: 'AI 運算平台代表，從 GPU、CUDA 到 Rubin，重點在整套 AI factory 生態。',
    detail:
        'NVIDIA 的角色不只是賣 GPU，而是把硬體、軟體、網路與開發者生態包成一套 AI 基礎建設。GPU 負責大量矩陣運算，CUDA 讓開發者可以穩定使用這些算力，NVLink、交換器與整機櫃設計則讓多顆 GPU 像一台巨型電腦一樣合作。\n\nRubin 可放在下一代 AI 平台章節。它代表 AI 需求從單一加速卡，走向「整櫃、整網路、整資料中心」的系統競爭。當模型進入 reasoning、long context、multi-agent workflow，瓶頸不只在算力，也在記憶體頻寬、節點互連、散熱、電力與軟體調度。',
    highlights: [
      'GPU 是 AI 訓練與高效推論核心',
      'CUDA 建立軟體護城河與開發者生態',
      'Rubin 代表下一代整機櫃 AI 平台',
      'AI factory 重視電力、散熱、網路與系統整合',
    ],
    icon: Icons.memory,
    color: Color(0xFF56A55B),
  ),
  AiCompany(
    ticker: 'AVGO',
    name: 'Broadcom',
    category: 'ASIC / 網通晶片 / 光通 / 客製化 AI 晶片',
    summary: '把 AI 伺服器連起來的關鍵角色，重點在 ASIC、網通晶片與光通訊。',
    detail:
        'Broadcom 適合拿來說明 AI 基礎建設的第二層：連接。大型模型不是跑在一台伺服器上，而是跑在由大量 GPU、CPU、記憶體與儲存組成的叢集上。這些節點需要交換器、網路晶片與高速光通訊，才能把資料快速搬到正確位置。\n\n另一個重點是客製化 ASIC。雲端大廠若有穩定且巨大的 AI 工作負載，可能用客製化晶片降低成本、功耗與供應依賴。這使 AVGO 同時連到「AI 資料中心網路」與「客製化 AI 晶片」兩條故事線。',
    highlights: [
      '交換器與網路晶片影響 AI 叢集效率',
      '光通訊需求隨資料中心流量增加',
      '客製化 ASIC 可降低特定工作負載成本',
      'GPU 與 CPU 擴建會同步放大網路需求',
    ],
    icon: Icons.hub,
    color: Color(0xFF1976D2),
  ),
  AiCompany(
    ticker: 'AMD',
    name: 'Advanced Micro Devices',
    category: 'GPU / EPYC CPU / 資料中心',
    summary: '同時具有 GPU 加速器與 EPYC CPU，是 CPU + GPU 協同的代表案例。',
    detail:
        'AMD 的內容可以分成兩條線：AI 加速器與資料中心 CPU。GPU 負責模型訓練與推論中的平行運算，但 CPU 仍要處理資料載入、前處理、排程、網路 I/O、儲存、虛擬化與服務管理。AI 伺服器越多，CPU 平台、記憶體通道與 PCIe/高速 I/O 的需求也會被放大。\n\nEPYC CPU 可用來解釋「AI 不是只有 GPU」這件事。推論服務上線後，系統常常需要同時處理 API 請求、資料庫查詢、向量檢索、模型呼叫與結果回傳，這些都需要 CPU 與 GPU 協同運作。',
    highlights: [
      'EPYC CPU 是資料中心平台的重要部分',
      'AI 加速器切入訓練與推論市場',
      '推論服務需要 CPU 處理請求與系統流程',
      'CPU、GPU、記憶體與 I/O 是一套平台',
    ],
    icon: Icons.developer_board,
    color: Color(0xFFD84315),
  ),
  AiCompany(
    ticker: 'INTC',
    name: 'Intel',
    category: 'CPU / AI PC / 邊緣 AI / 代工',
    summary: '用來說明 CPU 需求回升、AI PC、邊緣 AI 與半導體製造策略。',
    detail:
        'Intel 很適合放在「CPU 需求提升」章節。AI 熱潮表面上由 GPU 帶動，但資料中心仍需要 CPU 做一般運算、資料搬運、任務調度、網路協調與儲存管理。當企業把 AI 服務導入到搜尋、客服、程式開發、資料分析與內部流程，後端伺服器數量增加，也會推動 CPU 平台需求。\n\n另一條線是 AI PC 與邊緣 AI。當部分推論任務移到本地端，CPU、GPU、NPU 與作業系統的整合會變重要。Intel 也可以被放進晶圓代工與先進製程競爭的章節，說明 AI 時代不只有晶片設計，也有製造、封裝與供應鏈韌性。',
    highlights: [
      'CPU 負責 AI 系統的控制與一般運算',
      'AI PC 讓部分推論走向本地端',
      '邊緣 AI 重視功耗、延遲與整合',
      '代工與封裝影響供應鏈韌性',
    ],
    icon: Icons.computer,
    color: Color(0xFF0068B5),
  ),
  AiCompany(
    ticker: 'PLTR',
    name: 'Palantir',
    category: '企業 AI / Agent / 資料整合',
    summary: '代表企業 AI 軟體層：資料整合、權限控管、流程自動化與 Agent。',
    detail:
        'Palantir 的重點不是硬體，而是企業如何真正使用 AI。企業資料通常分散在 ERP、CRM、資料倉儲、文件、工廠系統與內部權限之中。要讓 AI 進入決策流程，必須先處理資料治理、權限、審計、工作流程與人機協作。\n\nAgent 在這裡不是單純聊天，而是「能連接工具並完成任務」的系統。例如查詢庫存、產生報表、分析異常、生成行動方案，再把結果送回企業流程。這也說明 AI 商業化不只靠模型能力，還需要軟體平台把模型放進真實場景。',
    highlights: [
      '企業導入 AI 需要資料治理與權限控管',
      'Agent 可串接工具、資料與工作流程',
      'AIP 類平台把模型放進營運決策',
      '軟體層決定 AI 是否能產生實際效率',
    ],
    icon: Icons.analytics,
    color: Color(0xFF263238),
  ),
  AiCompany(
    ticker: 'GOOGL',
    name: 'Alphabet / Google',
    category: 'Gemini / TPU / Google Cloud / AI 軟體生態',
    summary: '代表模型、雲端、自研 TPU 與應用場景整合，Rubin 則屬於 NVIDIA。',
    detail:
        'Google 適合放在雲端與軟體生態章節。它的重點是 Gemini、Google Cloud、TPU、自研模型、搜尋、廣告、YouTube、Android 與 Workspace 等大量應用場景。這些場景提供資料、使用者入口與商業化通路。\n\n需要特別釐清：Rubin 是 NVIDIA 的下一代 AI 平台，不是 Google。Google 的硬體關鍵字比較適合用 TPU；軟體關鍵字則是 Gemini 與雲端 AI 服務。把兩者分清楚，電子書內容會更專業，也能呈現「不同公司在 AI 產業鏈的位置不同」。',
    highlights: [
      'Gemini 是模型與產品整合重點',
      'TPU 代表自研 AI 加速器路線',
      'Google Cloud 承接企業 AI 需求',
      '搜尋、廣告與 Workspace 是 AI 應用場景',
    ],
    icon: Icons.cloud,
    color: Color(0xFF4285F4),
  ),
];

const List<AiTheme> aiThemes = [
  AiTheme(
    title: 'Rubin',
    subtitle: '下一代 AI 平台',
    description:
        'NVIDIA 下一代平台。重點從單卡效能走向整櫃系統、GPU/CPU 協同、記憶體頻寬、網路互連與 AI factory 設計。',
    icon: Icons.auto_awesome,
    color: Color(0xFF7CB342),
  ),
  AiTheme(
    title: 'CPU 需求提升',
    subtitle: 'GPU 之外的運算核心',
    description: 'AI 伺服器仍需要 CPU 處理資料前處理、任務排程、API 請求、I/O、網路協調、儲存與模型服務管理。',
    icon: Icons.settings_input_component,
    color: Color(0xFFFF8F00),
  ),
  AiTheme(
    title: '光通',
    subtitle: '資料中心高速連接',
    description: '模型越大，節點越多，資料搬運越重要。光通訊負責降低延遲、提高頻寬，讓大型 AI 叢集能有效連接。',
    icon: Icons.light_mode,
    color: Color(0xFF039BE5),
  ),
  AiTheme(
    title: 'Q 布',
    subtitle: '供應鏈與封裝觀察詞',
    description: '可作為討論 AI 伺服器、先進封裝、產能配置與供應鏈瓶頸的口語關鍵字。適合放在「供應鏈觀察」章節。',
    icon: Icons.account_tree,
    color: Color(0xFF8E24AA),
  ),
  AiTheme(
    title: 'ASIC',
    subtitle: '客製化 AI 晶片',
    description: '雲端大廠可能用客製化 ASIC 服務穩定工作負載，降低功耗與成本，並減少對通用 GPU 的單一路徑依賴。',
    icon: Icons.schema,
    color: Color(0xFF00897B),
  ),
  AiTheme(
    title: 'HBM',
    subtitle: '高頻寬記憶體',
    description: '大型模型不只需要算力，也需要資料快速進出。HBM 影響 GPU 效率、封裝難度、供應鏈產能與整體成本。',
    icon: Icons.storage,
    color: Color(0xFF5E35B1),
  ),
  AiTheme(
    title: '推論',
    subtitle: 'AI 從訓練走向使用',
    description: '當 AI 走向日常使用，推論成本、延遲、吞吐量與穩定性會變得更重要，也會帶動 CPU、GPU、ASIC 與雲端服務需求。',
    icon: Icons.speed,
    color: Color(0xFFE53935),
  ),
  AiTheme(
    title: 'Agent',
    subtitle: '能執行任務的 AI',
    description: 'Agent 結合模型、資料、工具、權限與流程，讓 AI 從回答問題走向執行任務，例如查資料、寫報告、呼叫 API。',
    icon: Icons.smart_toy,
    color: Color(0xFF3949AB),
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI 產業地圖',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E3A53),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5EFE4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0E3A53),
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: Color(0xFFE3DAC9)),
          ),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF092230), Color(0xFF123D50), Color(0xFFF5EFE4)],
              stops: [0, 0.42, 0.42],
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const HeroSection(),
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5EFE4),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                padding: const EdgeInsets.fromLTRB(18, 22, 18, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '開始閱讀',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 14),
                    HomeNavCard(
                      title: 'AI 公司清單',
                      subtitle: 'NVDA、AVGO、AMD、INTC、PLTR、GOOGL',
                      icon: Icons.list_alt,
                      color: const Color(0xFF0E3A53),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CompanyListPage(),
                          ),
                        );
                      },
                    ),
                    HomeNavCard(
                      title: '關鍵詞格子地圖',
                      subtitle: 'Rubin、CPU 需求提升、光通、Q 布、ASIC、HBM',
                      icon: Icons.grid_view,
                      color: const Color(0xFFB76E22),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ThemeGridPage(),
                          ),
                        );
                      },
                    ),
                    HomeNavCard(
                      title: '三大章節分頁',
                      subtitle: '設備股、軟體與 Agent、關鍵趨勢',
                      icon: Icons.tab,
                      color: const Color(0xFF3E6B48),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AiMapPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    const DisclaimerCard(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 420),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF092230), Color(0xFF0E3A53), Color(0xFF1F6F73)],
        ),
      ),
      child: Stack(
        children: [
          const Positioned(
            right: -78,
            top: 82,
            child: _GlowOrb(size: 210, color: Color(0x3359D6C9)),
          ),
          const Positioned(
            left: -58,
            bottom: 42,
            child: _GlowOrb(size: 150, color: Color(0x26F0C36D)),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(22, topInset + 18, 22, 34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'AI 產業地圖',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                      ),
                      child: const MusicButton(),
                    ),
                  ],
                ),
                const SizedBox(height: 52),
                const Text(
                  'AI INFRA',
                  style: TextStyle(
                    color: Color(0xFFF0C36D),
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3.5,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'GPU、CPU、光通\nRubin × Agent',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    height: 1.08,
                    letterSpacing: -1.2,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  '從晶片、伺服器、網路，到企業軟體與 Agent，快速看懂 AI 基礎建設的全景。',
                  style: TextStyle(
                    color: Color(0xDDE8EEF2),
                    height: 1.55,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 26),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    TopicChip(label: 'Rubin'),
                    TopicChip(label: 'CPU 需求提升'),
                    TopicChip(label: '光通'),
                    TopicChip(label: 'Agent'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [BoxShadow(color: color, blurRadius: 60, spreadRadius: 20)],
      ),
    );
  }
}

class TopicChip extends StatelessWidget {
  const TopicChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0C36D),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF102A3A),
          fontWeight: FontWeight.w900,
          fontSize: 16,
        ),
      ),
    );
  }
}

class HomeNavCard extends StatelessWidget {
  const HomeNavCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color.withValues(alpha: 0.12),
                foregroundColor: color,
                child: Icon(icon),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF64727B),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class DisclaimerCard extends StatelessWidget {
  const DisclaimerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(18),
        child: Text(
          '備註：本 App 是課堂電子書範例，內容用於產業介紹，不構成投資建議，也不提供買賣點或目標價。',
          style: TextStyle(height: 1.5, color: Color(0xFF5B554B)),
        ),
      ),
    );
  }
}

class CompanyListPage extends StatelessWidget {
  const CompanyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 公司清單')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: aiCompanies.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final company = aiCompanies[index];

          return CompanyTile(
            company: company,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CompanyDetailPage(company: company),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class CompanyTile extends StatelessWidget {
  const CompanyTile({super.key, required this.company, required this.onTap});

  final AiCompany company;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: company.color.withValues(alpha: 0.14),
                foregroundColor: company.color,
                child: Icon(company.icon),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          company.ticker,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            company.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Color(0xFF64727B)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      company.category,
                      style: TextStyle(
                        color: company.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(company.summary, style: const TextStyle(height: 1.4)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class CompanyDetailPage extends StatelessWidget {
  const CompanyDetailPage({super.key, required this.company});

  final AiCompany company;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${company.ticker} ${company.name}')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: company.color,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(company.icon, size: 46, color: Colors.white),
                  const SizedBox(height: 18),
                  Text(
                    company.ticker,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    company.category,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                company.detail,
                style: const TextStyle(fontSize: 16, height: 1.65),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '觀察重點',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 10),
          ...company.highlights.map(
            (highlight) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(Icons.check_circle, color: company.color),
                title: Text(highlight),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ThemeGridPage extends StatelessWidget {
  const ThemeGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI 關鍵詞格子地圖')),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: aiThemes.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 260,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          mainAxisExtent: 330,
        ),
        itemBuilder: (context, index) {
          return ThemeCard(theme: aiThemes[index]);
        },
      ),
    );
  }
}

class ThemeCard extends StatelessWidget {
  const ThemeCard({super.key, required this.theme});

  final AiTheme theme;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: theme.color.withValues(alpha: 0.14),
              foregroundColor: theme.color,
              child: Icon(theme.icon),
            ),
            const SizedBox(height: 14),
            Text(
              theme.title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              theme.subtitle,
              style: TextStyle(
                color: theme.color,
                fontWeight: FontWeight.w800,
                fontSize: 13,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              theme.description,
              style: const TextStyle(
                height: 1.34,
                color: Color(0xFF4F5B62),
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AiMapPage extends StatelessWidget {
  const AiMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('三大章節'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xFFBFD2DD),
            indicatorColor: Color(0xFFF0C36D),
            tabs: [
              Tab(text: '設備股'),
              Tab(text: '軟體 Agent'),
              Tab(text: '關鍵趨勢'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChapterView(
              title: 'AI 設備股',
              body:
                  'AI 設備股不是只有 GPU。完整的 AI 基礎建設包含 GPU、CPU、ASIC、HBM、伺服器、交換器、光通訊、電力與散熱。GPU 負責模型運算，CPU 負責系統控制與資料流程，網路與光通訊則決定大量節點能否有效合作。當 AI 需求從訓練擴散到推論，硬體需求會從單一加速卡變成整個資料中心平台的升級。',
              bullets: [
                'NVDA：GPU、CUDA、Rubin 與整機櫃 AI factory',
                'AVGO：ASIC、交換器、網通晶片與光通訊',
                'AMD：AI 加速器與 EPYC CPU 的平台協同',
                'INTC：CPU、AI PC、邊緣 AI 與代工策略',
              ],
            ),
            ChapterView(
              title: '軟體與 Agent',
              body:
                  'AI 軟體層的重點是把模型放進真實工作流程。企業通常不缺模型展示，而是缺資料整合、權限控管、審計紀錄、工具串接與流程設計。Agent 的價值在於它能使用工具、讀取資料、執行任務並回到企業系統，而不是只停留在聊天介面。',
              bullets: [
                'PLTR：企業資料治理、AIP、決策流程與 Agent',
                'GOOGL：Gemini、TPU、Google Cloud 與產品場景',
                'Agent：模型 + 工具 + 權限 + 工作流程',
                '企業 AI：導入速度取決於資料品質與流程重設',
              ],
            ),
            ChapterView(
              title: '關鍵趨勢',
              body:
                  'AI 產業可以用關鍵詞建立地圖。Rubin 代表下一代整機櫃 AI 平台，CPU 需求提升說明 GPU 之外仍有大量一般運算與系統管理需求，光通與 HBM 代表資料搬運瓶頸，ASIC 代表客製化與成本優化，推論與 Agent 則代表 AI 從研發走向大規模使用。',
              bullets: [
                'Rubin：下一代 AI factory 與整櫃系統競爭',
                'CPU：資料處理、調度、I/O、網路與服務管理',
                '光通：大型 AI 叢集的高速低延遲連接',
                '推論：AI 商業化後的成本、延遲與效率戰場',
                'Agent：讓 AI 從回答問題走向完成任務',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ChapterView extends StatelessWidget {
  const ChapterView({
    super.key,
    required this.title,
    required this.body,
    required this.bullets,
  });

  final String title;
  final String body;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              body,
              style: const TextStyle(fontSize: 16, height: 1.65),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ...bullets.map(
          (bullet) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.arrow_circle_right),
              title: Text(bullet),
            ),
          ),
        ),
      ],
    );
  }
}

class MusicButton extends StatefulWidget {
  const MusicButton({super.key});

  @override
  State<MusicButton> createState() => _MusicButtonState();
}

class _MusicButtonState extends State<MusicButton> {
  static const String bundledAudioPath = 'assets/audio/tech_bg.mp3';
  static const MethodChannel _audioChannel = MethodChannel(
    'flutter03ebook/background_music',
  );

  bool _isPlaying = false;
  bool _isBusy = false;

  Future<void> _toggleMusic() async {
    if (_isBusy) {
      return;
    }

    setState(() {
      _isBusy = true;
    });

    try {
      if (_isPlaying) {
        await _audioChannel.invokeMethod<void>('pause');
        if (mounted) {
          setState(() {
            _isPlaying = false;
          });
        }
        return;
      }

      await _audioChannel.invokeMethod<void>('play', {
        'asset': bundledAudioPath,
      });
      if (mounted) {
        setState(() {
          _isPlaying = true;
        });
      }
    } catch (error) {
      if (mounted) {
        _showPlaybackError(error);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBusy = false;
        });
      }
    }
  }

  void _showPlaybackError(Object error) {
    final message = error.toString();
    final shortMessage = message.length > 160
        ? '${message.substring(0, 160)}...'
        : message;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('音檔已找到，但播放失敗：$shortMessage')));
  }

  @override
  void dispose() {
    unawaited(_audioChannel.invokeMethod<void>('pause'));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _isPlaying ? '暫停背景音樂' : '播放背景音樂',
      onPressed: _isBusy ? null : _toggleMusic,
      icon: _isBusy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(_isPlaying ? Icons.music_off : Icons.music_note),
    );
  }
}
