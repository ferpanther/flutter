import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NumbersApp());
}

enum Lang { en, fr, ar, es, de, it, ko, zh, ja, hi, pt, ru }

const Map<Lang, String> langNames = {
  Lang.en: 'English',
  Lang.fr: 'Français',
  Lang.ar: 'العربية (Arabic)',
  Lang.es: 'Español',
  Lang.de: 'Deutsch',
  Lang.it: 'Italiano',
  Lang.ko: '한국어 (Korean)',
  Lang.zh: '中文 (Chinese)',
  Lang.ja: '日本語 (Japanese)',
  Lang.hi: 'हिन्दी (Hindi)',
  Lang.pt: 'Português',
  Lang.ru: 'Русский (Russian)',
};

const Map<Lang, String> langLocales = {
  Lang.en: 'en-GB',
  Lang.fr: 'fr-FR',
  Lang.ar: 'ar-SA',
  Lang.es: 'es-ES',
  Lang.de: 'de-DE',
  Lang.it: 'it-IT',
  Lang.ko: 'ko-KR',
  Lang.zh: 'zh-CN',
  Lang.ja: 'ja-JP',
  Lang.hi: 'hi-IN',
  Lang.pt: 'pt-PT',
  Lang.ru: 'ru-RU',
};

class NumbersApp extends StatelessWidget {
  const NumbersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Numbers & Counting',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool _isTestMode = false;
  Lang _selectedLang = Lang.en;
  int _maxRange = 10;

  String _t(String key) {
    final translations = {
      'title': {Lang.en: 'Numbers & Counting', Lang.fr: 'Nombres et Comptage', Lang.ar: 'الأرقام والعد', Lang.es: 'Números y Contar', Lang.de: 'Zahlen und Zählen', Lang.it: 'Numeri e Conteggio', Lang.ko: '숫자와 세기', Lang.zh: '数字与计数', Lang.ja: '数字と数え方', Lang.hi: 'संख्या और गिनती', Lang.pt: 'Números e Contagem', Lang.ru: 'Числа и Счет'},
      'test': {Lang.en: 'Test', Lang.fr: 'Test', Lang.ar: 'اختبار', Lang.es: 'Prueba', Lang.de: 'Test', Lang.it: 'Test', Lang.ko: '테스트', Lang.zh: '测试', Lang.ja: 'テスト', Lang.hi: 'परीक्षण', Lang.pt: 'Teste', Lang.ru: 'Тест'},
      'learn': {Lang.en: 'Learn', Lang.fr: 'Apprendre', Lang.ar: 'تعلم', Lang.es: 'Aprender', Lang.de: 'Lernen', Lang.it: 'Impara', Lang.ko: '배우기', Lang.zh: '学习', Lang.ja: '学ぶ', Lang.hi: 'सीखें', Lang.pt: 'Aprender', Lang.ru: 'Учить'},
      'add': {Lang.en: 'Add', Lang.fr: 'Addition', Lang.ar: 'جمع', Lang.es: 'Suma', Lang.de: 'Addieren', Lang.it: 'Addizione', Lang.ko: '더하기', Lang.zh: '加法', Lang.ja: '足し算', Lang.hi: 'जोड़', Lang.pt: 'Somar', Lang.ru: 'Сложение'},
      'subtract': {Lang.en: 'Subtract', Lang.fr: 'Soustraction', Lang.ar: 'طرح', Lang.es: 'Resta', Lang.de: 'Subtrahieren', Lang.it: 'Sottrazione', Lang.ko: '빼기', Lang.zh: '减法', Lang.ja: '引き算', Lang.hi: 'घटाना', Lang.pt: 'Subtrair', Lang.ru: 'Вычитание'},
      'multiply': {Lang.en: 'Multiply', Lang.fr: 'Multiplication', Lang.ar: 'ضرب', Lang.es: 'Multiplicar', Lang.de: 'Multiplizieren', Lang.it: 'Moltiplicazione', Lang.ko: '곱하기', Lang.zh: '乘法', Lang.ja: '掛け算', Lang.hi: 'गुणा', Lang.pt: 'Multiplicar', Lang.ru: 'Умножение'},
      'divide': {Lang.en: 'Divide', Lang.fr: 'Division', Lang.ar: 'قسمة', Lang.es: 'Dividir', Lang.de: 'Dividieren', Lang.it: 'Divisione', Lang.ko: '나누기', Lang.zh: '除法', Lang.ja: '割り算', Lang.hi: 'भाग', Lang.pt: 'Dividir', Lang.ru: 'Деление'},
    };
    return translations[key]?[_selectedLang] ?? key;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      key: ValueKey('${_selectedLang}_$_maxRange'),
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          toolbarHeight: 90,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [Colors.white, Colors.red],
                center: Alignment(0, -0.1),
                radius: 5.0,
              ),
            ),
          ),
          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Math Trainer',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_t('test'), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 4),
                  Switch(
                    value: _isTestMode,
                    activeColor: Colors.blue,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    onChanged: (v) => setState(() => _isTestMode = v),
                  ),
                  const SizedBox(width: 6),
                  DropdownButton<int>(
                    value: _maxRange,
                    dropdownColor: Colors.white,
                    style: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                    underline: const SizedBox(),
                    onChanged: (v) => setState(() => _maxRange = v!),
                    items: [10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
                        .map((v) => DropdownMenuItem(
                              value: v,
                              child: Text('0–$v'),
                            ))
                        .toList(),
                  ),
                  const SizedBox(width: 6),
                  DropdownButton<Lang>(
                    value: _selectedLang,
                    dropdownColor: Colors.white,
                    style: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                    underline: const SizedBox(),
                    onChanged: (v) => setState(() => _selectedLang = v!),
                    items: Lang.values
                        .map((l) => DropdownMenuItem(
                              value: l,
                              child: Text(langNames[l]!),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(38),
            child: Padding(
              padding: const EdgeInsets.only(top: 0),
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.center,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.black54,
                indicatorColor: Colors.indigo,
                tabs: [
                  Tab(text: _t('learn')),
                  Tab(text: _t('add')),
                  Tab(text: _t('subtract')),
                  Tab(text: _t('multiply')),
                  Tab(text: _t('divide')),
                ],
              ),
            ),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              colors: [Colors.white, Colors.red, Colors.blue],
              center: Alignment(0, -0.5),
              radius: 1.5,
            ),
          ),
          child: TabBarView(
            children: [
              OperationView(mode: OpMode.learn, isTestMode: _isTestMode, lang: _selectedLang, maxRange: _maxRange),
              OperationView(mode: OpMode.add, isTestMode: _isTestMode, lang: _selectedLang, maxRange: _maxRange),
              OperationView(mode: OpMode.subtract, isTestMode: _isTestMode, lang: _selectedLang, maxRange: _maxRange),
              OperationView(mode: OpMode.multiply, isTestMode: _isTestMode, lang: _selectedLang, maxRange: _maxRange),
              OperationView(mode: OpMode.divide, isTestMode: _isTestMode, lang: _selectedLang, maxRange: _maxRange),
            ],
          ),
        ),
      ),
    );
  }
}

enum OpMode { learn, add, subtract, multiply, divide }

class Equation {
  final String text;
  final int result;
  final String speechText;
  final int? op1;
  final int? op2;
  final String? operator;
  Equation(this.text, this.result, this.speechText, {this.op1, this.op2, this.operator});
}

class OperationView extends StatefulWidget {
  final OpMode mode;
  final bool isTestMode;
  final Lang lang;
  final int maxRange;
  const OperationView({super.key, required this.mode, required this.isTestMode, required this.lang, required this.maxRange});

  @override
  State<OperationView> createState() => _OperationViewState();
}

class _OperationViewState extends State<OperationView> {
  final FlutterTts _tts = FlutterTts();
  final Random _random = Random();
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final Set<int> _usedIndices = {};
  List<Equation> _equations = [];
  int _currentIndex = 0;

  List<Color> _obj1 = [];
  List<Color> _obj2 = [];
  List<Color> _objResult = [];
  Color _color1 = Colors.blue;
  Color _color2 = Colors.green;
  Color _color3 = Colors.orange;

  String _ttsStatus = 'Initializing...';
  int _score = 0;
  int _totalAttempts = 0;
  bool _showingFeedback = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _initEquations();
    _updateUI();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        var engines = await _tts.getEngines;
        if (engines.contains('com.google.android.tts')) {
          await _tts.setEngine('com.google.android.tts');
        }
      }
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        await _tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playback, [
          IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
          IosTextToSpeechAudioCategoryOptions.mixWithOthers
        ]);
      }
      String locale = langLocales[widget.lang]!;
      await _tts.setLanguage(locale);
      await _tts.setSpeechRate(0.45);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      if (mounted) {
        setState(() => _ttsStatus = 'Ready');
        Future.delayed(const Duration(milliseconds: 400), () => _speakAndFocus());
      }
    } catch (e) {
      if (mounted) setState(() => _ttsStatus = 'Error');
    }
  }

  @override
  void didUpdateWidget(OperationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.lang != oldWidget.lang) {
      _initTts();
    }
    if (widget.isTestMode != oldWidget.isTestMode || widget.lang != oldWidget.lang || widget.maxRange != oldWidget.maxRange) {
      if (widget.lang != oldWidget.lang || widget.maxRange != oldWidget.maxRange) {
        _initEquations();
        _currentIndex = 0;
      }
      _showingFeedback = false;
      if (widget.isTestMode && _equations.isNotEmpty) {
        _currentIndex = _random.nextInt(_equations.length);
      }
      _updateUI();
      _speakAndFocus();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _tts.stop();
    super.dispose();
  }

  void _requestInputFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_focusNode.canRequestFocus) {
        _focusNode.requestFocus();
      }
    });
  }

  String _t(String key) {
    final translations = {
      'score': {Lang.en: 'Score', Lang.fr: 'Score', Lang.ar: 'النتيجة', Lang.es: 'Puntuación', Lang.de: 'Ergebnis', Lang.it: 'Punteggio', Lang.ko: '점수', Lang.zh: '得分', Lang.ja: 'スコア', Lang.hi: 'स्कोर', Lang.pt: 'Pontuação', Lang.ru: 'Счет'},
      'correct': {Lang.en: 'Correct!', Lang.fr: 'Correct!', Lang.ar: 'صحيح!', Lang.es: '¡Correcto!', Lang.de: 'Richtig!', Lang.it: 'Corretto!', Lang.ko: '정답입니다!', Lang.zh: '正确！', Lang.ja: '正解です！', Lang.hi: 'सही!', Lang.pt: 'Correto!', Lang.ru: 'Верно!'},
      'false': {Lang.en: 'False.', Lang.fr: 'Faux.', Lang.ar: 'خطأ.', Lang.es: 'Falso.', Lang.de: 'Falsch.', Lang.it: 'Sbagliato.', Lang.ko: '틀렸습니다.', Lang.zh: '错误。', Lang.ja: '不正解です。', Lang.hi: 'गलत।', Lang.pt: 'Falso.', Lang.ru: 'Ложно.'},
      'the_answer_is': {Lang.en: 'The answer is', Lang.fr: 'La réponse est', Lang.ar: 'الإجابة هي', Lang.es: 'La respuesta es', Lang.de: 'Die Antwort ist', Lang.it: 'La risposta è', Lang.ko: '정답은', Lang.zh: '答案是', Lang.ja: '答えは', Lang.hi: 'उत्तर है', Lang.pt: 'A resposta é', Lang.ru: 'Ответ'},
      'what_number': {Lang.en: 'What number is this?', Lang.fr: 'Quel est ce nombre ?', Lang.ar: 'ما هذا الرقم؟', Lang.es: '¿Qué número es este?', Lang.de: 'Was ist das für eine Zahl?', Lang.it: 'Che numero è questo?', Lang.ko: '이것은 무슨 숫자입니까?', Lang.zh: '这是什么数字？', Lang.ja: 'これは何の数字ですか？', Lang.hi: 'यह कौन सी संख्या है?', Lang.pt: 'Que número é este?', Lang.ru: 'Что это за число?'},
      'what_is_answer': {Lang.en: 'What is the answer?', Lang.fr: 'Quelle est la réponse ?', Lang.ar: 'ما هي الإجابة؟', Lang.es: '¿Cuál es la respuesta?', Lang.de: 'Was ist die Antwort?', Lang.it: 'Qual è la risposta?', Lang.ko: '정답은 무엇입니까?', Lang.zh: '答案是什么？', Lang.ja: '答えは何ですか？', Lang.hi: 'उत्तर क्या है?', Lang.pt: 'Qual è la resposta?', Lang.ru: 'Какой ответ?'},
      'jump_to_result': {Lang.en: 'Jump to result', Lang.fr: 'Aller au résultat', Lang.ar: 'انتقل إلى النتيجة', Lang.es: 'Ir al resultado', Lang.de: 'Zum Ergebnis springen', Lang.it: 'Vai al risultato', Lang.ko: '결과로 이동', Lang.zh: '跳转到结果', Lang.ja: '結果にジャンプ', Lang.hi: 'परिणाम पर जाएं', Lang.pt: 'Ir para o resultado', Lang.ru: 'Перейти к результату'},
      'jump_to_equation': {Lang.en: 'Jump to equation', Lang.fr: 'Aller à l\'équation', Lang.ar: 'انتقل إلى المعادلة', Lang.es: 'Ir a la ecuación', Lang.de: 'Zur Gleichung springen', Lang.it: 'Vai all\'equazione', Lang.ko: '수식으로 이동', Lang.zh: '跳转到等式', Lang.ja: '式에 점프', Lang.hi: 'समीकरण पर जाएं', Lang.pt: 'Ir para a equação', Lang.ru: 'Перейти к уравнению'},
      'enter_hint': {Lang.en: 'Enter your answer', Lang.fr: 'Entrez votre réponse', Lang.ar: 'أدخل إجابتك', Lang.es: 'Introduce tu respuesta', Lang.de: 'Geben Sie Ihre Antwort ein', Lang.it: 'Inserisci la tua risposta', Lang.ko: '정답을 입력하세요', Lang.zh: '输入你的答案', Lang.ja: '答えを入力してください', Lang.hi: 'अपना उत्तर दर्ज करें', Lang.pt: 'Digite sua resposta', Lang.ru: 'Введите ответ'},
      'equals_what': {Lang.en: 'equals what?', Lang.fr: 'égale quoi ?', Lang.ar: 'يساوي ماذا؟', Lang.es: '¿es igual a qué?', Lang.de: 'ist gleich was?', Lang.it: 'quanto fa?', Lang.ko: '얼마입니까?', Lang.zh: '等于多少？', Lang.ja: 'はいくつですか？', Lang.hi: 'कितना होता है?', Lang.pt: 'é igual a quanto?', Lang.ru: 'равно чему?'},
      'plus': {Lang.en: 'plus', Lang.fr: 'plus', Lang.ar: 'زائد', Lang.es: 'más', Lang.de: 'plus', Lang.it: 'più', Lang.ko: '더하기', Lang.zh: '加', Lang.ja: 'プラス', Lang.hi: 'प्लस', Lang.pt: 'mais', Lang.ru: 'плюс'},
      'minus': {Lang.en: 'minus', Lang.fr: 'moins', Lang.ar: 'ناقص', Lang.es: 'menos', Lang.de: 'minus', Lang.it: 'meno', Lang.ko: '빼기', Lang.zh: '减', Lang.ja: 'マイナス', Lang.hi: 'मा이너स', Lang.pt: 'menos', Lang.ru: 'минус'},
      'times': {Lang.en: 'times', Lang.fr: 'fois', Lang.ar: 'ضرب', Lang.es: 'por', Lang.de: 'mal', Lang.it: 'per', Lang.ko: '곱하기', Lang.zh: '乘', Lang.ja: 'かける', Lang.hi: 'गुणा', Lang.pt: 'vezes', Lang.ru: 'умножить на'},
      'divided_by': {Lang.en: 'divided by', Lang.fr: 'divisé par', Lang.ar: 'مقسوما على', Lang.es: 'dividido por', Lang.de: 'geteilt durch', Lang.it: 'diviso', Lang.ko: '나누기', Lang.zh: '除以', Lang.ja: '割る', Lang.hi: 'भाग', Lang.pt: 'dividido por', Lang.ru: 'разделить на'},
      'equals': {Lang.en: 'equals', Lang.fr: 'égale', Lang.ar: 'يساوي', Lang.es: 'es igual a', Lang.de: 'gleich', Lang.it: 'uguale', Lang.ko: '은', Lang.zh: '等于', Lang.ja: 'イコール', Lang.hi: 'बराबर', Lang.pt: 'é igual a', Lang.ru: 'равно'},
    };
    return translations[key]?[widget.lang] ?? key;
  }

  String _convertToWord(int n) {
    if (n == 0) {
      final zeros = {Lang.en: 'zero', Lang.fr: 'zéro', Lang.ar: 'صفر', Lang.es: 'cero', Lang.de: 'null', Lang.it: 'zero', Lang.ko: '영', Lang.zh: '零', Lang.ja: 'れい', Lang.hi: 'शून्य', Lang.pt: 'zero', Lang.ru: 'ноль'};
      return zeros[widget.lang] ?? '0';
    }
    const Map<Lang, List<String>> unitsMap = {
      Lang.en: ['', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen', 'sixteen', 'seventeen', 'eighteen', 'nineteen'],
      Lang.fr: ['', 'un', 'deux', 'trois', 'quatre', 'cinq', 'six', 'sept', 'huit', 'neuf', 'dix', 'onze', 'douze', 'treize', 'quatorze', 'quinze', 'seize', 'dix-sept', 'dix-huit', 'dix-neuf'],
      Lang.ar: ['', 'واحد', 'اثنان', 'ثلاثة', 'أربعة', 'خمسة', 'ستة', 'سبعة', 'ثمانية', 'تسعة', 'عشرة', 'أحد عشر', 'اثنا عشر', 'ثلاثة عشر', 'أربعة عشر', 'خمسة عشر', 'ستة عشر', 'سبعة عشر', 'ثمانية عشر', 'تسعة عشر'],
      Lang.es: ['', 'uno', 'dos', 'tres', 'cuatro', 'cinco', 'seis', 'siete', 'ocho', 'nueve', 'diez', 'once', 'doce', 'trece', 'catorce', 'quince', 'dieciséis', 'diecisiete', 'dieciocho', 'diecinueve'],
      Lang.de: ['', 'eins', 'zwei', 'drei', 'vier', 'fünf', 'sechs', 'sieben', 'acht', 'neun', 'zehn', 'elf', 'zwölf', 'dreizehn', 'vierzehn', 'fünfzehn', 'sechzehn', 'siebzehn', 'achtzehn', 'neunzehn'],
      Lang.it: ['', 'uno', 'due', 'tre', 'quattro', 'cinque', 'sei', 'sette', 'otto', 'nove', 'dieci', 'undici', 'dodici', 'tredici', 'quattordici', 'quindici', 'sedici', 'diciassette', 'diciotto', 'diciannove'],
      Lang.ko: ['', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구', '십', '십일', '십이', '십삼', '십사', '십오', '십육', '십칠', '십팔', '십구'],
      Lang.zh: ['', '一', '二', '三', '四', '五', '六', '七', '八', '九', '十', '十一', '十二', '十三', '十四', '十五', '十六', '十七', '十八', '十九'],
      Lang.ja: ['', 'いち', 'に', 'さん', 'し', 'ご', 'ろく', 'なな', 'はち', 'きゅう', 'じゅう', 'じゅういち', 'じゅうに', 'じゅうさん', 'じゅうし', 'じゅうご', 'じゅうろく', 'じゅうなな', 'じゅうはち', 'じゅうきゅう'],
      Lang.hi: ['', 'एक', 'दो', 'तीन', 'चार', 'पाँच', 'छह', 'सात', 'आठ', 'नौ', 'दस', 'ग्यारह', 'बारह', 'तेरह', 'चौदह', 'पंद्रह', 'सोलह', 'सत्रह', 'अठारह', 'उन्नीस'],
      Lang.pt: ['', 'um', 'dois', 'três', 'quatro', 'cinco', 'seis', 'sete', 'oito', 'nove', 'dez', 'onze', 'doze', 'treze', 'quatorze', 'quinze', 'dezesseis', 'dezessete', 'dezoito', 'dezenove'],
      Lang.ru: ['', 'один', 'два', 'три', 'четыре', 'пять', 'шесть', 'семь', 'восемь', 'девять', 'десять', 'одиннадцать', 'двенадцать', 'тринадцать', 'четырнадцать', 'пятнадцать', 'шестнадцать', 'семнадцать', 'восемнадцать', 'девятнадцать'],
    };
    const Map<Lang, List<String>> tensMap = {
      Lang.en: ['', '', 'twenty', 'thirty', 'forty', 'fifty', 'sixty', 'seventy', 'eighty', 'ninety'],
      Lang.fr: ['', '', 'vingt', 'trente', 'quarante', 'cinquante', 'soixante', 'soixante-dix', 'quatre-vingt', 'quatre-vingt-dix'],
      Lang.ar: ['', '', 'عشرون', 'ثلاثون', 'أربعون', 'خمسون', 'ستون', 'سبعون', 'ثمانون', 'تسعون'],
      Lang.es: ['', '', 'veinte', 'treinta', 'cuarenta', 'cincuenta', 'sesenta', 'setenta', 'ochenta', 'noventa'],
      Lang.de: ['', '', 'zwanzig', 'dreißig', 'vierzig', 'fünfzig', 'sechzig', 'siebzig', 'achtzig', 'neunzig'],
      Lang.it: ['', '', 'venti', 'trenta', 'quaranta', 'cinquanta', 'sessanta', 'settanta', 'ottanta', 'noventa'],
      Lang.ko: ['', '', '이십', '삼십', '사십', '오십', '육십', '칠십', '팔십', '구십'],
      Lang.zh: ['', '', '二十', '三十', '四十', '五十', '六十', '七十', '八十', '九十'],
      Lang.ja: ['', '', 'にじゅう', 'さんじゅう', 'よんじゅう', 'ごじゅう', 'ろくじゅう', 'ななじゅう', 'はちじゅう', 'きゅうじゅう'],
      Lang.hi: ['', '', 'बीस', 'तीस', 'चालीस', 'पचास', 'साठ', 'सत्तर', 'अस्सी', 'नब्बे'],
      Lang.pt: ['', '', 'vinte', 'trinta', 'quarenta', 'cinquenta', 'sessenta', 'setenta', 'oitenta', 'noventa'],
      Lang.ru: ['', '', 'двадцать', 'тридцать', 'сорок', 'пятьдесят', 'шестьдесят', 'семьдесят', 'восемьдесят', 'девяносто'],
    };

    final units = unitsMap[widget.lang]!;
    final tens = tensMap[widget.lang]!;

    if (n < 20) return units[n];
    if (n == 100) {
      final hundred = {Lang.en: 'one hundred', Lang.fr: 'cent', Lang.ar: 'مائة', Lang.es: 'cien', Lang.de: 'hundert', Lang.it: 'cento', Lang.ko: '백', Lang.zh: '一百', Lang.ja: 'ひゃく', Lang.hi: 'एक सौ', Lang.pt: 'cem', Lang.ru: 'сто'};
      return hundred[widget.lang]!;
    }
    if (widget.lang == Lang.de) {
      if (n % 10 == 0) return tens[n ~/ 10];
      return "${units[n % 10]}und${tens[n ~/ 10]}";
    }
    if (widget.lang == Lang.ar) {
      if (n % 10 == 0) return tens[n ~/ 10];
      return "${units[n % 10]} و ${tens[n ~/ 10]}";
    }
    if (widget.lang == Lang.fr) {
      if (n < 70) {
        if (n % 10 == 0) return tens[n ~/ 10];
        if (n % 10 == 1) return "${tens[n ~/ 10]} et un";
        return "${tens[n ~/ 10]}-${units[n % 10]}";
      } else if (n < 80) {
        if (n == 71) return "soixante et onze";
        return "soixante-${units[n - 60]}";
      } else if (n < 90) {
        if (n == 80) return "quatre-vingts";
        return "quatre-vingt-${units[n - 80]}";
      } else {
        return "quatre-vingt-${units[n - 80]}";
      }
    }
    if (widget.lang == Lang.es || widget.lang == Lang.pt) {
      if (n % 10 == 0) return tens[n ~/ 10];
      return "${tens[n ~/ 10]} e ${units[n % 10]}";
    }
    if (widget.lang == Lang.zh || widget.lang == Lang.ja || widget.lang == Lang.ko) {
      return tens[n ~/ 10] + units[n % 10];
    }
    if (n < 100) {
      return tens[n ~/ 10] + (n % 10 != 0 ? ' ${units[n % 10]}' : '');
    }
    return n.toString();
  }

  void _initEquations() {
    _equations.clear();
    final plusStr = _t('plus');
    final minusStr = _t('minus');
    final timesStr = _t('times');
    final dividedByStr = _t('divided_by');
    final equalsStr = _t('equals');

    switch (widget.mode) {
      case OpMode.learn:
        for (int i = 0; i <= widget.maxRange; i++) {
          _equations.add(Equation(i.toString(), i, _convertToWord(i)));
        }
        break;
      case OpMode.add:
        for (int i = 0; i <= widget.maxRange; i++) {
          for (int j = 0; j <= widget.maxRange - i; j++) {
            int res = i + j;
            _equations.add(Equation("$i + $j = $res", res, "${_convertToWord(i)} $plusStr ${_convertToWord(j)} $equalsStr ${_convertToWord(res)}", op1: i, op2: j, operator: "+"));
          }
        }
        break;
      case OpMode.subtract:
        for (int i = 0; i <= widget.maxRange; i++) {
          for (int j = 0; j <= i; j++) {
            int res = i - j;
            _equations.add(Equation("$i - $j = $res", res, "${_convertToWord(i)} $minusStr ${_convertToWord(j)} $equalsStr ${_convertToWord(res)}", op1: i, op2: j, operator: "-"));
          }
        }
        break;
      case OpMode.multiply:
        for (int i = 0; i <= widget.maxRange; i++) {
          for (int j = 0; j <= widget.maxRange; j++) {
            int res = i * j;
            if (res <= widget.maxRange) {
              _equations.add(Equation("$i × $j = $res", res, "${_convertToWord(i)} $timesStr ${_convertToWord(j)} $equalsStr ${_convertToWord(res)}", op1: i, op2: j, operator: "×"));
            }
          }
        }
        break;
      case OpMode.divide:
        for (int i = 1; i <= widget.maxRange; i++) {
          for (int j = 1; j <= widget.maxRange; j++) {
            if (i % j == 0) {
              int res = i ~/ j;
              _equations.add(Equation("$i ÷ $j = $res", res, "${_convertToWord(i)} $dividedByStr ${_convertToWord(j)} $equalsStr ${_convertToWord(res)}", op1: i, op2: j, operator: "÷"));
            }
          }
        }
        break;
    }
  }

  void _updateUI() {
    if (_equations.isEmpty) return;
    final eq = _equations[_currentIndex];
    _color1 = Colors.primaries[(_currentIndex * 3) % Colors.primaries.length];
    _color2 = Colors.primaries[(_currentIndex * 3 + 1) % Colors.primaries.length];
    _color3 = Colors.primaries[(_currentIndex * 3 + 2) % Colors.primaries.length];
    _obj1 = List.generate(eq.op1 ?? 0, (_) => _color1);
    _obj2 = List.generate(eq.op2 ?? 0, (_) => _color2);
    switch (widget.mode) {
      case OpMode.learn:
        _objResult = List.generate(eq.result, (_) => _color1);
        break;
      case OpMode.add:
        _objResult = [..._obj1, ..._obj2];
        break;
      case OpMode.subtract:
        _obj1 = [
          ...List.generate(eq.result, (_) => _color1),
          ...List.generate(eq.op2 ?? 0, (_) => _color2),
        ];
        _obj2 = List.generate(eq.op2 ?? 0, (_) => _color2);
        _objResult = List.generate(eq.result, (_) => _color1);
        _color3 = _color1;
        break;
      case OpMode.multiply:
      case OpMode.divide:
        _objResult = List.generate(eq.result, (_) => _color3);
        break;
    }
  }

  Future<void> _speakAndFocus() async {
    if (!mounted || _equations.isEmpty) return;
    final eq = _equations[_currentIndex];
    String textToSpeak = eq.speechText;
    if (widget.isTestMode && !_showingFeedback) {
      if (widget.mode == OpMode.learn) {
        textToSpeak = _t('what_number');
      } else {
        final equalsStr = _t('equals');
        if (textToSpeak.contains(equalsStr)) {
          textToSpeak = textToSpeak.split(equalsStr).first.trim() + " " + _t('equals_what');
        } else {
          textToSpeak = _t('what_is_answer');
        }
      }
    }
    try {
      await _tts.stop();
      await _tts.speak(textToSpeak);
    } catch (e) {
      debugPrint('Error speaking: $e');
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
        _requestInputFocus();
      }
    }
  }

  void _next() {
    if (_equations.isEmpty || _isProcessing) return;
    setState(() {
      _isProcessing = true;
      if (widget.isTestMode) {
        _totalAttempts++;
        if (_usedIndices.length >= _equations.length) _usedIndices.clear();
        int nextIndex;
        do {
          nextIndex = _random.nextInt(_equations.length);
        } while (_usedIndices.contains(nextIndex));
        _currentIndex = nextIndex;
        _usedIndices.add(_currentIndex);
      } else {
        _currentIndex = (_currentIndex + 1) % _equations.length;
      }
      _showingFeedback = false;
      _updateUI();
    });
    _speakAndFocus();
  }

  void _previous() {
    if (_equations.isEmpty || _isProcessing) return;
    setState(() {
      _isProcessing = true;
      if (widget.isTestMode) {
        _totalAttempts++;
        int prevIndex = _random.nextInt(_equations.length);
        _currentIndex = prevIndex;
      } else {
        _currentIndex = (_currentIndex - 1 + _equations.length) % _equations.length;
      }
      _showingFeedback = false;
      _updateUI();
    });
    _speakAndFocus();
  }

  Future<void> _onSubmitted(String value) async {
    if (_showingFeedback || _equations.isEmpty || _isProcessing) return;
    final eq = _equations[_currentIndex];
    if (widget.isTestMode) {
      final answer = int.tryParse(value.trim());
      if (answer == null && value.trim().isNotEmpty) {
        _controller.clear();
        return;
      }
      bool isCorrect = answer == eq.result;
      setState(() {
        _isProcessing = true;
        _showingFeedback = true;
        _totalAttempts++;
        if (isCorrect) _score++;
      });
      String feedbackText = isCorrect ? _t('correct') : _t('false');
      String resultText = "${_t('the_answer_is')} ${_convertToWord(eq.result)}.";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$feedbackText Correct answer: ${eq.result}'),
          duration: const Duration(seconds: 2),
          backgroundColor: isCorrect ? Colors.green : Colors.red,
        ),
      );
      await _tts.stop();
      await _tts.speak("$feedbackText $resultText");
      await Future.delayed(const Duration(seconds: 2));
      if (mounted && _showingFeedback) {
        _next();
      } else if (mounted) {
        setState(() => _isProcessing = false);
        _requestInputFocus();
      }
    } else {
      String normalize(String s) => s.replaceAll(' ', '').replaceAll('×', '*').replaceAll('x', '*').replaceAll('÷', '/').toLowerCase();
      String query = normalize(value);
      if (query.isEmpty) return;
      int index = _equations.indexWhere((e) => normalize(e.text).startsWith(query));
      if (index == -1) index = _equations.indexWhere((e) => normalize(e.text).contains(query));
      if (index == -1) {
        final number = int.tryParse(value);
        if (number != null) index = _equations.indexWhere((e) => e.result == number);
      }
      if (index != -1) {
        setState(() {
          _isProcessing = true;
          _currentIndex = index;
          _updateUI();
        });
        _speakAndFocus();
      }
    }
    _controller.clear();
  }

  Widget _buildCircleWrap(List<Color> colors) {
    if (colors.isEmpty) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 4,
      runSpacing: 4,
      children: colors.map((color) => Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          )).toList(),
    );
  }

  Widget _buildDisplayEquation() {
    final eq = _equations[_currentIndex];
    if (widget.isTestMode && !_showingFeedback) {
      if (widget.mode == OpMode.learn) return const Text("?", style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold));
      return RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.black),
          children: [
            TextSpan(text: "${eq.op1} ", style: TextStyle(color: _color1)),
            TextSpan(text: "${eq.operator} "),
            TextSpan(text: "${eq.op2} ", style: TextStyle(color: _color2)),
            const TextSpan(text: " = ?"),
          ],
        ),
      );
    }
    if (widget.mode == OpMode.learn) {
      return Text(eq.text, style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: _color1));
    }
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.black),
        children: [
          TextSpan(text: "${eq.op1} ", style: TextStyle(color: _color1)),
          TextSpan(text: "${eq.operator} "),
          TextSpan(text: "${eq.op2} ", style: TextStyle(color: _color2)),
          const TextSpan(text: " = "),
          TextSpan(text: "${eq.result}", style: TextStyle(color: _color3)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_equations.isEmpty) return const Center(child: CircularProgressIndicator());
    final currentEq = _equations[_currentIndex];
    String getEquationInWords() {
      if (widget.isTestMode && !_showingFeedback) return _t('what_is_answer');
      if (widget.mode == OpMode.learn) {
        return _convertToWord(currentEq.result);
      } else {
        return "${_convertToWord(currentEq.op1 ?? 0)} ${currentEq.operator} ${_convertToWord(currentEq.op2 ?? 0)} = ${_convertToWord(currentEq.result)}";
      }
    }
    return Column(
      children: [
        const SizedBox(height: 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (widget.isTestMode) Text('${_t('score')}: $_score / $_totalAttempts', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
              const Spacer(),
              Text(_ttsStatus, style: TextStyle(fontSize: 10, color: _ttsStatus.contains('Error') ? Colors.red : Colors.green)),
            ],
          ),
        ),
        GestureDetector(
          onTap: _isProcessing ? null : _speakAndFocus,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                FittedBox(child: _buildDisplayEquation()),
                Text(getEquationInWords(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.black54)),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(icon: const Icon(Icons.arrow_back_ios), iconSize: 22, onPressed: _isProcessing ? null : _previous),
              const SizedBox(width: 8),
              SizedBox(
                width: 200,
                height: 40,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  enabled: !_isProcessing,
                  decoration: InputDecoration(
                    hintText: widget.isTestMode ? _t('enter_hint') : (widget.mode == OpMode.learn ? _t('jump_to_result') : _t('jump_to_equation')),
                    border: const OutlineInputBorder(),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  onChanged: (value) {
                    if (widget.isTestMode && !_showingFeedback && !_isProcessing) {
                      final answer = int.tryParse(value.trim());
                      if (answer != null && answer == currentEq.result) _onSubmitted(value);
                    }
                  },
                  onSubmitted: _onSubmitted,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(icon: const Icon(Icons.arrow_forward_ios), iconSize: 22, onPressed: _isProcessing ? null : _next),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (currentEq.op1 != null) ...[
                    _buildCircleWrap(_obj1),
                    const SizedBox(height: 8),
                    Text(currentEq.operator ?? '', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    _buildCircleWrap(_obj2),
                    const SizedBox(height: 5),
                    const Text('=', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                  ],
                  if (!widget.isTestMode || widget.mode == OpMode.learn || _showingFeedback) _buildCircleWrap(_objResult),
                  const SizedBox(height: 5),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
