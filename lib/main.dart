import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '掌上生活',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF9F6F0),
        useMaterial3: true,
      ),
      home: const MainAppScreen(),
    );
  }
}

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _currentIndex = 2; // 默认选中中间的「信用卡」Tab
  bool _isMasked = false;

  // 锁卡状态
  bool lockNoCardDomestic = false;
  bool lockSwipeDomestic = false;
  bool lockPayDomestic = false;
  bool lockNoCardOverseas = false;
  bool lockSwipeOverseas = false;

  // 多样化账单数据
  final List> transactions = [
    {'title': '便利蜂便利店', 'time': '今天 08:30', 'amount': '-12.50'},
    {'title': 'Manner Coffee', 'time': '今天 09:15', 'amount': '-5.00'},
    {'title': '真功夫快餐', 'time': '今天 12:05', 'amount': '-28.00'},
    {'title': '抖音短视频平台', 'time': '今天 14:30', 'amount': '-39.90'},
    {'title': '便利蜂夜宵便当', 'time': '昨天 21:10', 'amount': '-19.80'},
    {'title': 'Manner Coffee', 'time': '昨天 09:00', 'amount': '-5.00'},
    {'title': '大型商超及网络汇总', 'time': '前期账单汇总', 'amount': '-974.31'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildCurrentPage(),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFEAEAEA), width: 0.5)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildTabItem(0, '发现', Icons.explore_outlined),
            _buildTabItem(1, '惠生活', Icons.card_giftcard_outlined),
            _buildCenterTabItem(2),
            _buildTabItem(3, '车·商城', Icons.directions_car_outlined),
            _buildTabItem(4, '我的', Icons.person_outline),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, String label, IconData icon) {
    bool isSelected = _currentIndex == index;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? const Color(0xFFD9381E) : Colors.grey, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? const Color(0xFFD9381E) : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterTabItem(int index) {
    bool isSelected = _currentIndex == index;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFFF6600), Color(0xFFD9381E)]),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD9381E).withAlpha(76),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.credit_card, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 4),
          Text(
            '信用卡',
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? const Color(0xFFD9381E) : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (_currentIndex) {
      case 0:
        return _buildDiscoverPage();
      case 1:
        return _buildPlaceholderPage('惠生活');
      case 3:
        return _buildPlaceholderPage('车·商城');
      case 4:
        return _buildMinePage();
      case 2:
      default:
        return _buildCreditCardPage();
    }
  }

  Widget _buildMinePage() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        // 用户头部
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(color: Color(0xFFE8DCCB), shape: BoxShape.circle),
                  child: const Center(child: Text('👨', style: TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text('鹏鹏', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => setState(() => _isMasked = !_isMasked),
                          child: Icon(_isMasked ? Icons.visibility_off : Icons.visibility, size: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFFFF0EB), borderRadius: BorderRadius.circular(10)),
                      child: const Text('还款免费，一键直达 >', style: TextStyle(fontSize: 11, color: Color(0xFFD9381E))),
                    ),
                  ],
                )
              ],
            ),
            const Row(
              children: [
                Icon(Icons.chat_bubble_outline, size: 22),
                SizedBox(width: 16),
                Icon(Icons.settings_outlined, size: 22),
              ],
            )
          ],
        ),
        const SizedBox(height: 16),

        // 三列资产
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAssetItem('积分', _isMasked ? '***' : '200'),
              _buildAssetItem('额度信贷', _isMasked ? '***' : '-25.61'),
              _buildAssetItem('朝朝宝', _isMasked ? '***' : '0.00'),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 通知栏
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFF9F2), borderRadius: BorderRadius.circular(8)),
          child: const Row(
            children: [
              Icon(Icons.notifications_none, size: 16, color: Color(0xFFC67232)),
              SizedBox(width: 6),
              Text('通知 您有1张优惠券即将过期，请尽快使用哦~', style: TextStyle(fontSize: 12, color: Color(0xFFC67232))),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 账单主卡片
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Text('账单', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(width: 8),
                      Text('个人消费卡账户', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  InkWell(
                    onTap: () => setState(() => _currentIndex = 2),
                    child: const Text('查账 >', style: TextStyle(color: Color(0xFFFF6600), fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text('剩余应还', style: TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 4),
              const Text('¥51,879.98', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 12),
              const Text('12月20日前应还 ¥44,415.04', style: TextStyle(fontSize: 13, color: Colors.grey)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFDDD)), shape: const StadiumBorder()),
                    child: const Text('分期还款', style: TextStyle(color: Colors.black54, fontSize: 13)),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => _showMsg('还款处理中'),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFDDA066), foregroundColor: Colors.white, shape: const StadiumBorder()),
                    child: const Text('还款', style: TextStyle(fontSize: 13)),
                  )
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 安全中心跳转
        InkWell(
          onTap: () => _navigateToLockPage(context),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('安全中心', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('锁卡、解锁太麻烦？现在手机桌面就能搞定！', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Text('一键锁卡 >', style: TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAssetItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildDiscoverPage() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFFFF6F4C), Color(0xFFFF4500)]),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: Colors.white.withAlpha(64), borderRadius: BorderRadius.circular(20)),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.white70, size: 18),
                    SizedBox(width: 8),
                    Text('境外游领320元汇率补贴', style: TextStyle(color: Colors.white, fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildDiscoverIcon('买单', Icons.credit_card),
                  _buildDiscoverIcon('查账', Icons.description),
                  _buildDiscoverIcon('还款', Icons.undo),
                  _buildDiscoverIcon('分期', Icons.bar_chart),
                ],
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildDiscoverIcon(String label, IconData icon) {
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white.withAlpha(46), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildCreditCardPage() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(color: Color.fromRGBO(0,0,0,0.02), blurRadius: 8)]),
          margin: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('VISA全币种国际信用卡', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), color: const Color(0xFFF5F5F5), child: const Text('人民币信用', style: TextStyle(fontSize: 12, color: Colors.grey))),
                ],
              ),
              const SizedBox(height: 14),
              const Text('预估当前欠款', style: TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 6),
              const Text('¥51,879.98', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('固定总额度', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const Text('¥54,000.00', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('可用额度', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const Text('¥-25.61', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFD9381E))),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: transactions.length,
              separatorBuilder: (ctx, idx) => const Divider(color: Color(0xFFF5F5F5)),
              itemBuilder: (ctx, idx) {
                final item = transactions[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['title']!, style: const TextStyle(fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(item['time']!, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                      Text(item['amount']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              },
            ),
          ),
        )
      ],
    );
  }

  void _navigateToLockPage(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => _buildLockView()));
  }

  Widget _buildLockView() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('一键锁卡'),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      backgroundColor: const Color(0xFFF9F6F0),
      body: ListView(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(18),
            height: 160,
            decoration: BoxDecoration(color: const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(14)),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('招商银行', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('银联 火影忍者火之意志卡', style: TextStyle(color: Colors.white60, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('6225 **** **** 9462', style: TextStyle(color: Colors.white, letterSpacing: 2, fontFamily: 'monospace')),
                  ],
                )
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('境内消费', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          _buildLockRow('无卡交易', '快捷、网络交易等', lockNoCardDomestic, (val) => setState(() => lockNoCardDomestic = val)),
          _buildLockRow('刷卡交易', '刷卡、插卡、闪付', lockSwipeDomestic, (val) => setState(() => lockSwipeDomestic = val)),
          _buildLockRow('PAY交易', '手机PAY', lockPayDomestic, (val) => setState(() => lockPayDomestic = val)),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('境外消费', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          _buildLockRow('无卡交易', '快捷、网络交易等', lockNoCardOverseas, (val) => setState(() => lockNoCardOverseas = val)),
          _buildLockRow('刷卡交易', '刷卡、插卡、闪付', lockSwipeOverseas, (val) => setState(() => lockSwipeOverseas = val)),
        ],
      ),
    );
  }

  Widget _buildLockRow(String title, String desc, bool isLocked, ValueChanged<bool> onChanged) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: const EdgeInsets.only(bottom: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 3),
              Text(desc, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          Switch(
            value: isLocked,
            activeColor: const Color(0xFF1AAD19),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderPage(String title) {
    return Center(child: Text(title));
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
