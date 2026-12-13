import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/cart_service.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  final urun = Product(
    id: 1,
    title: 'Test Ürünü',
    category: 'Test',
    price: 10.5,
    description: 'Açıklama',
    image: 'https://example.com/a.png',
  );

  setUp(() {
    CartService.instance.clear();
  });

  test('ürün sepete eklenir', () {
    CartService.instance.add(urun);
    expect(CartService.instance.count, 1);
    expect(CartService.instance.total, 10.5);
  });

  test('ürün sepetten çıkarılır', () {
    CartService.instance.add(urun);
    CartService.instance.removeAt(0);
    expect(CartService.instance.count, 0);
  });

  test('json dönüşümü çalışır', () {
    final kopya = Product.fromJson(urun.toJson());
    expect(kopya.title, urun.title);
    expect(kopya.price, urun.price);
  });
}
