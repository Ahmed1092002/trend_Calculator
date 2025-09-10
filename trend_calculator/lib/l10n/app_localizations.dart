class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  // App Title
  String get appTitle => isArabic ? 'حاسبة مؤشرات البورصة' : 'Stock Market Calculator';

  // Navigation
  String get home => isArabic ? 'الرئيسية' : 'Home';
  String get calculator => isArabic ? 'الحاسبة' : 'Calculator';
  String get analysis => isArabic ? 'التحليل' : 'Analysis';
  String get settings => isArabic ? 'الإعدادات' : 'Settings';

  // Stock Data Input
  String get stockSymbol => isArabic ? 'رمز السهم' : 'Stock Symbol';
  String get stockName => isArabic ? 'اسم السهم' : 'Stock Name';
  String get currentPrice => isArabic ? 'السعر الحالي' : 'Current Price';
  String get openPrice => isArabic ? 'سعر الافتتاح' : 'Open Price';
  String get highPrice => isArabic ? 'أعلى سعر' : 'High Price';
  String get lowPrice => isArabic ? 'أقل سعر' : 'Low Price';
  String get previousClose => isArabic ? 'سعر الإغلاق السابق' : 'Previous Close';
  String get volume => isArabic ? 'حجم التداول' : 'Volume';
  String get change => isArabic ? 'التغيير' : 'Change';
  String get changePercent => isArabic ? 'نسبة التغيير' : 'Change %';

  // Technical Indicators
  String get technicalIndicators => isArabic ? 'المؤشرات الفنية' : 'Technical Indicators';
  String get movingAverages => isArabic ? 'المتوسطات المتحركة' : 'Moving Averages';
  String get sma5 => isArabic ? 'المتوسط المتحرك 5 أيام' : 'SMA 5 Days';
  String get sma10 => isArabic ? 'المتوسط المتحرك 10 أيام' : 'SMA 10 Days';
  String get sma20 => isArabic ? 'المتوسط المتحرك 20 يوم' : 'SMA 20 Days';
  String get sma50 => isArabic ? 'المتوسط المتحرك 50 يوم' : 'SMA 50 Days';
  String get sma200 => isArabic ? 'المتوسط المتحرك 200 يوم' : 'SMA 200 Days';
  String get ema12 => isArabic ? 'المتوسط الأسي 12 يوم' : 'EMA 12 Days';
  String get ema26 => isArabic ? 'المتوسط الأسي 26 يوم' : 'EMA 26 Days';

  String get oscillators => isArabic ? 'المذبذبات' : 'Oscillators';
  String get rsi => isArabic ? 'مؤشر القوة النسبية' : 'RSI';
  String get macd => isArabic ? 'مؤشر MACD' : 'MACD';
  String get macdSignal => isArabic ? 'إشارة MACD' : 'MACD Signal';
  String get macdHistogram => isArabic ? 'هيستوجرام MACD' : 'MACD Histogram';
  String get stochasticK => isArabic ? 'ستوكاستيك %K' : 'Stochastic %K';
  String get stochasticD => isArabic ? 'ستوكاستيك %D' : 'Stochastic %D';
  String get williamsR => isArabic ? 'ويليامز %R' : 'Williams %R';

  String get bands => isArabic ? 'الشرائط' : 'Bands';
  String get bollingerUpper => isArabic ? 'بولينجر العلوي' : 'Bollinger Upper';
  String get bollingerMiddle => isArabic ? 'بولينجر الوسط' : 'Bollinger Middle';
  String get bollingerLower => isArabic ? 'بولينجر السفلي' : 'Bollinger Lower';

  String get volatility => isArabic ? 'التقلبات' : 'Volatility';
  String get atr => isArabic ? 'متوسط المدى الحقيقي' : 'ATR';

  String get supportResistance => isArabic ? 'الدعم والمقاومة' : 'Support & Resistance';
  String get supportLevel => isArabic ? 'مستوى الدعم' : 'Support Level';
  String get resistanceLevel => isArabic ? 'مستوى المقاومة' : 'Resistance Level';

  // Analysis & Recommendations
  String get recommendation => isArabic ? 'التوصية' : 'Recommendation';
  String get strongBuy => isArabic ? 'شراء قوي' : 'Strong Buy';
  String get buy => isArabic ? 'شراء' : 'Buy';
  String get hold => isArabic ? 'احتفاظ' : 'Hold';
  String get sell => isArabic ? 'بيع' : 'Sell';
  String get strongSell => isArabic ? 'بيع قوي' : 'Strong Sell';
  String get confidence => isArabic ? 'مستوى الثقة' : 'Confidence Level';
  String get strength => isArabic ? 'قوة الإشارة' : 'Signal Strength';
  String get reasons => isArabic ? 'الأسباب' : 'Reasons';

  // Signal Strength
  String get weak => isArabic ? 'ضعيف' : 'Weak';
  String get moderate => isArabic ? 'متوسط' : 'Moderate';
  String get strong => isArabic ? 'قوي' : 'Strong';
  String get veryStrong => isArabic ? 'قوي جداً' : 'Very Strong';

  // Buttons
  String get addStock => isArabic ? 'إضافة سهم' : 'Add Stock';
  String get calculate => isArabic ? 'حساب' : 'Calculate';
  String get clear => isArabic ? 'مسح' : 'Clear';
  String get refresh => isArabic ? 'تحديث' : 'Refresh';
  String get save => isArabic ? 'حفظ' : 'Save';
  String get cancel => isArabic ? 'إلغاء' : 'Cancel';
  String get edit => isArabic ? 'تعديل' : 'Edit';
  String get delete => isArabic ? 'حذف' : 'Delete';

  // Messages
  String get noDataAvailable => isArabic ? 'لا توجد بيانات متاحة' : 'No data available';
  String get addStockDataFirst => isArabic ? 'يرجى إضافة بيانات السهم أولاً' : 'Please add stock data first';
  String get insufficientData => isArabic ? 'البيانات غير كافية للحساب' : 'Insufficient data for calculation';
  String get calculationInProgress => isArabic ? 'جاري الحساب...' : 'Calculating...';
  String get dataAddedSuccessfully => isArabic ? 'تم إضافة البيانات بنجاح' : 'Data added successfully';
  String get dataUpdatedSuccessfully => isArabic ? 'تم تحديث البيانات بنجاح' : 'Data updated successfully';
  String get dataDeletedSuccessfully => isArabic ? 'تم حذف البيانات بنجاح' : 'Data deleted successfully';

  // Settings
  String get language => isArabic ? 'اللغة' : 'Language';
  String get arabic => isArabic ? 'العربية' : 'Arabic';
  String get english => isArabic ? 'الإنجليزية' : 'English';
  String get theme => isArabic ? 'المظهر' : 'Theme';
  String get light => isArabic ? 'فاتح' : 'Light';
  String get dark => isArabic ? 'داكن' : 'Dark';
  String get system => isArabic ? 'النظام' : 'System';

  // Key Factors
  String get keyFactors => isArabic ? 'العوامل المهمة' : 'Key Factors';
  String get keyFactorsDescription => isArabic
      ? 'العوامل الرقمية المهمة التي يجب مراعاتها عند اتخاذ قرارات الاستثمار:'
      : 'Important numerical factors to consider when making investment decisions:';

  // Additional missing strings
  String get quickStats => isArabic ? 'الإحصائيات السريعة' : 'Quick Stats';
  String get recentStocks => isArabic ? 'الأسهم الأخيرة' : 'Recent Stocks';
  String get viewAnalysis => isArabic ? 'عرض التحليل' : 'View Analysis';
  String get basicInformation => isArabic ? 'المعلومات الأساسية' : 'Basic Information';
  String get priceInformation => isArabic ? 'معلومات الأسعار' : 'Price Information';
  String get highLowPrices => isArabic ? 'أعلى وأقل الأسعار' : 'High & Low Prices';
  String get volumeInformation => isArabic ? 'معلومات الحجم' : 'Volume Information';
  String get editStock => isArabic ? 'تعديل السهم' : 'Edit Stock';
  String get requiredField => isArabic ? 'هذا الحقل مطلوب' : 'This field is required';
  String get invalidPrice => isArabic ? 'سعر غير صحيح' : 'Invalid price';
  String get invalidVolume => isArabic ? 'حجم غير صحيح' : 'Invalid volume';
  String get update => isArabic ? 'تحديث' : 'Update';
  String get confirmDelete => isArabic ? 'هل أنت متأكد من الحذف؟' : 'Are you sure you want to delete?';
  String get overview => isArabic ? 'نظرة عامة' : 'Overview';
  String get noRecommendation => isArabic ? 'لا توجد توصية' : 'No recommendation available';
  String get addMoreData => isArabic ? 'أضف المزيد من البيانات' : 'Add more data';
  String get keyMetrics => isArabic ? 'المقاييس الرئيسية' : 'Key Metrics';

  // Theme related
  String get themeMode => isArabic ? 'وضع المظهر' : 'Theme Mode';
  String get currentTheme => isArabic ? 'المظهر الحالي' : 'Current Theme';
  String get selectTheme => isArabic ? 'اختر المظهر' : 'Select Theme';
  String get themeDescription => isArabic
      ? 'اختر المظهر المناسب لك: فاتح، داكن، أو تلقائي'
      : 'Choose the theme that suits you: light, dark, or automatic';

  // Error Messages
  String get errorOccurred => isArabic ? 'حدث خطأ' : 'An error occurred';
  String get invalidInput => isArabic ? 'إدخال غير صحيح' : 'Invalid input';
  String get networkError => isArabic ? 'خطأ في الشبكة' : 'Network error';
  String get calculationError => isArabic ? 'خطأ في الحساب' : 'Calculation error';

  // Helper method
  bool get isArabic => languageCode == 'ar';
}
