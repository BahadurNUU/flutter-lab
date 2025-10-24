import 'package:flutter/material.dart';
import 'currency_service.dart';
import 'currency_model.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _currencyCodeController = TextEditingController();

  List<CurrencyRate> _currencyRates = [];
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _fetchRates() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _currencyRates = [];
    });

    try {
      final date = _dateController.text.trim();
      final currencyCode = _currencyCodeController.text.trim().toLowerCase();

      if (currencyCode.isEmpty || currencyCode == 'all') {
        final rates = await CurrencyService.getAllCurrencies(
          date: date.isEmpty ? null : date,
        );
        setState(() {
          _currencyRates = rates;
          _isLoading = false;
        });
      } else {
        final rate = await CurrencyService.getCurrencyByCode(
          currencyCode.toUpperCase(),
          date: date.isEmpty ? null : date,
        );
        setState(() {
          _currencyRates = [rate];
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Exchange Rates'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: 'Date (YYYY-MM-DD)',
                hintText: 'Leave empty for today',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _currencyCodeController,
              decoration: const InputDecoration(
                labelText: 'Currency Code',
                hintText: 'USD, RUB, or "all" for all currencies',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _fetchRates,
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Fetch Rates'),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _buildResultsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 60),
            const SizedBox(height: 16),
            Text(
              'Error: $_errorMessage',
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (_currencyRates.isEmpty) {
      return const Center(
        child: Text('No data available. Enter parameters and tap "Fetch Rates".'),
      );
    }

    return ListView.builder(
      itemCount: _currencyRates.length,
      itemBuilder: (context, index) {
        final rate = _currencyRates[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            title: Text('${rate.ccyNmEn} (${rate.code})'),
            subtitle: Text('Rate: ${rate.rate} UZS\nDate: ${rate.date}'),
            trailing: Text(
              rate.nominal,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}