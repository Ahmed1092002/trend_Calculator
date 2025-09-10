import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/stock_provider.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import '../models/stock_data.dart';
import '../widgets/theme_switch.dart';

class AddStockScreen extends StatefulWidget {
  final int? stockIndex;

  const AddStockScreen({super.key, this.stockIndex});

  @override
  State<AddStockScreen> createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State<AddStockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _symbolController = TextEditingController();
  final _nameController = TextEditingController();
  final _currentPriceController = TextEditingController();
  final _openPriceController = TextEditingController();
  final _highPriceController = TextEditingController();
  final _lowPriceController = TextEditingController();
  final _previousCloseController = TextEditingController();
  final _volumeController = TextEditingController();
  final _bookValueController = TextEditingController();
  final _earningsPerShareController = TextEditingController();
  final _nominalValueController = TextEditingController();
  final _marketValueController = TextEditingController();
  final _firstSupportController = TextEditingController();
  final _secondSupportController = TextEditingController();
  final _firstResistanceController = TextEditingController();
  final _secondResistanceController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.stockIndex != null) {
      _loadExistingData();
    }
  }

  void _loadExistingData() {
    final stockProvider = Provider.of<StockProvider>(context, listen: false);
    final stock = stockProvider.stockDataList[widget.stockIndex!];

    _symbolController.text = stock.symbol;
    _nameController.text = stock.name;
    _currentPriceController.text = stock.currentPrice.toString();
    _openPriceController.text = stock.openPrice.toString();
    _highPriceController.text = stock.highPrice.toString();
    _lowPriceController.text = stock.lowPrice.toString();
    _previousCloseController.text = stock.previousClose.toString();
    _volumeController.text = stock.volume.toString();
    _bookValueController.text = stock.bookValue.toString();
    _earningsPerShareController.text = stock.earningsPerShare.toString();
    _nominalValueController.text = stock.nominalValue.toString();
    _marketValueController.text = stock.marketValue.toString();
    _firstSupportController.text = stock.firstSupport.toString();
    _secondSupportController.text = stock.secondSupport.toString();
    _firstResistanceController.text = stock.firstResistance.toString();
    _secondResistanceController.text = stock.secondResistance.toString();
  }

  @override
  void dispose() {
    _symbolController.dispose();
    _nameController.dispose();
    _currentPriceController.dispose();
    _openPriceController.dispose();
    _highPriceController.dispose();
    _lowPriceController.dispose();
    _previousCloseController.dispose();
    _volumeController.dispose();
    _bookValueController.dispose();
    _earningsPerShareController.dispose();
    _nominalValueController.dispose();
    _marketValueController.dispose();
    _firstSupportController.dispose();
    _secondSupportController.dispose();
    _firstResistanceController.dispose();
    _secondResistanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        final l10n = AppLocalizations(languageProvider.currentLanguage);

        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          appBar: AppBar(
            title: Text(
              widget.stockIndex != null ? l10n.editStock : l10n.addStock,
              style: GoogleFonts.cairo(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            elevation: 0,
            actions: [
              const ThemeSwitch(isCompact: true),
            ],
          ),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Basic Information Card
                  _buildCard(
                    context,
                    l10n.basicInformation,
                    Icons.info_outline,
                    [
                      _buildTextField(
                        controller: _symbolController,
                        label: l10n.stockSymbol,
                        hint: 'AAPL',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.requiredField;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _nameController,
                        label: l10n.stockName,
                        hint: 'Apple Inc.',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.requiredField;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Price Information Card
                  _buildCard(
                    context,
                    l10n.priceInformation,
                    Icons.attach_money,
                    [
                      _buildTextField(
                        controller: _currentPriceController,
                        label: l10n.currentPrice,
                        hint: '150.00',
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.requiredField;
                          }
                          if (double.tryParse(value) == null || double.parse(value) <= 0) {
                            return l10n.invalidPrice;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _openPriceController,
                              label: l10n.openPrice,
                              hint: '149.50',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return l10n.invalidPrice;
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _previousCloseController,
                              label: l10n.previousClose,
                              hint: '148.75',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return l10n.invalidPrice;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // High/Low Price Card
                  _buildCard(
                    context,
                    l10n.highLowPrices,
                    Icons.trending_up,
                    [
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _highPriceController,
                              label: l10n.highPrice,
                              hint: '151.20',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return l10n.invalidPrice;
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _lowPriceController,
                              label: l10n.lowPrice,
                              hint: '148.30',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return l10n.invalidPrice;
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Volume Card
                  _buildCard(
                    context,
                    l10n.volumeInformation,
                    Icons.bar_chart,
                    [
                      _buildTextField(
                        controller: _volumeController,
                        label: l10n.volume,
                        hint: '1000000',
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.requiredField;
                          }
                          if (int.tryParse(value) == null || int.parse(value) < 0) {
                            return l10n.invalidVolume;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Financial Indicators Card
                  _buildCard(
                    context,
                    'المؤشرات المالية',
                    Icons.account_balance_wallet,
                    [
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _bookValueController,
                              label: 'القيمة الدفترية',
                              hint: '50.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _earningsPerShareController,
                              label: 'ربحية السهم',
                              hint: '5.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _nominalValueController,
                              label: 'القيمة الاسمية',
                              hint: '10.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _marketValueController,
                              label: 'القيمة السوقية',
                              hint: '1000000',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Support & Resistance Card
                  _buildCard(
                    context,
                    'الدعم والمقاومة',
                    Icons.trending_up,
                    [
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _firstSupportController,
                              label: 'الدعم الأول',
                              hint: '45.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _secondSupportController,
                              label: 'الدعم الثاني',
                              hint: '40.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _firstResistanceController,
                              label: 'المقاومة الأولى',
                              hint: '60.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _secondResistanceController,
                              label: 'المقاومة الثانية',
                              hint: '70.00',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return l10n.requiredField;
                                }
                                if (double.tryParse(value) == null || double.parse(value) <= 0) {
                                  return 'قيمة غير صحيحة';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _isLoading ? null : () => Navigator.pop(context),
                          child: Text(l10n.cancel),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _saveStockData,
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text(widget.stockIndex != null ? l10n.update : l10n.save),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCard(BuildContext context, String title, IconData icon, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters:
          keyboardType == TextInputType.number ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))] : null,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
      ),
    );
  }

  void _saveStockData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final currentPrice = double.parse(_currentPriceController.text);
      final openPrice = double.parse(_openPriceController.text);
      final highPrice = double.parse(_highPriceController.text);
      final lowPrice = double.parse(_lowPriceController.text);
      final previousClose = double.parse(_previousCloseController.text);
      final volume = int.parse(_volumeController.text);
      final bookValue = double.parse(_bookValueController.text);
      final earningsPerShare = double.parse(_earningsPerShareController.text);
      final nominalValue = double.parse(_nominalValueController.text);
      final marketValue = double.parse(_marketValueController.text);
      final firstSupport = double.parse(_firstSupportController.text);
      final secondSupport = double.parse(_secondSupportController.text);
      final firstResistance = double.parse(_firstResistanceController.text);
      final secondResistance = double.parse(_secondResistanceController.text);

      final change = currentPrice - previousClose;
      final changePercent = (change / previousClose) * 100;

      final stockData = StockData(
        symbol: _symbolController.text.toUpperCase(),
        name: _nameController.text,
        currentPrice: currentPrice,
        openPrice: openPrice,
        highPrice: highPrice,
        lowPrice: lowPrice,
        previousClose: previousClose,
        volume: volume,
        change: change,
        changePercent: changePercent,
        bookValue: bookValue,
        earningsPerShare: earningsPerShare,
        nominalValue: nominalValue,
        marketValue: marketValue,
        firstSupport: firstSupport,
        secondSupport: secondSupport,
        firstResistance: firstResistance,
        secondResistance: secondResistance,
        timestamp: DateTime.now(),
      );

      final stockProvider = Provider.of<StockProvider>(context, listen: false);

      if (widget.stockIndex != null) {
        stockProvider.updateStockData(widget.stockIndex!, stockData);
      } else {
        stockProvider.addStockData(stockData);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.stockIndex != null
                  ? AppLocalizations(Provider.of<LanguageProvider>(context, listen: false).currentLanguage)
                      .dataUpdatedSuccessfully
                  : AppLocalizations(Provider.of<LanguageProvider>(context, listen: false).currentLanguage)
                      .dataAddedSuccessfully,
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
