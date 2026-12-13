import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/cart_service.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _aramaController = TextEditingController();
  List<Product> _urunler = [];
  List<Product> _filtrelenen = [];
  bool _yukleniyor = true;

  @override
  void initState() {
    super.initState();
    _urunleriYukle();
  }

  @override
  void dispose() {
    _aramaController.dispose();
    super.dispose();
  }

  Future<void> _urunleriYukle() async {
    final veri = await rootBundle.loadString('assets/data/products.json');
    final liste = json.decode(veri) as List<dynamic>;
    final urunler = liste
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
    setState(() {
      _urunler = urunler;
      _filtrelenen = urunler;
      _yukleniyor = false;
    });
  }

  void _ara(String metin) {
    final aranan = metin.toLowerCase().trim();
    setState(() {
      _filtrelenen = _urunler.where((u) {
        return u.title.toLowerCase().contains(aranan) ||
            u.category.toLowerCase().contains(aranan);
      }).toList();
    });
  }

  Widget _banner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 90,
        width: double.infinity,
        child: Image.network(
          'https://wantapi.com/assets/banner.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.blue.shade50,
              alignment: Alignment.center,
              child: const Text(
                'GIFT STORE',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keşfet', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          ListenableBuilder(
            listenable: CartService.instance,
            builder: (context, child) {
              final adet = CartService.instance.count;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: IconButton(
                  onPressed: () => Navigator.pushNamed(context, '/sepet'),
                  icon: Badge(
                    isLabelVisible: adet > 0,
                    label: Text('$adet'),
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: _yukleniyor
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  TextField(
                    controller: _aramaController,
                    onChanged: _ara,
                    decoration: InputDecoration(
                      hintText: 'Ürün ara',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _banner(),
                  const SizedBox(height: 12),
                  Expanded(
                    child: _filtrelenen.isEmpty
                        ? const Center(child: Text('Ürün bulunamadı'))
                        : GridView.builder(
                            padding: const EdgeInsets.only(bottom: 16),
                            itemCount: _filtrelenen.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.72,
                            ),
                            itemBuilder: (context, index) {
                              return ProductCard(product: _filtrelenen[index]);
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
