import '../models/category.dart';
import '../models/product.dart';

class MockDataService {
  // Datos simulados de categorías
  static List<Category> getCategories() {
    return [
      Category(
        id: 0,
        name: 'Todos',
        description: 'Ver todos los productos',
        iconName: 'grid_four',
        colorCode: '#E91E63',
      ),
      Category(
        id: 1,
        name: 'Vestidos',
        description: 'Vestidos elegantes y casuales',
        iconName: 'dress',
        colorCode: '#F8BBD9',
      ),
      Category(
        id: 2,
        name: 'Blusas',
        description: 'Blusas y camisas de moda',
        iconName: 'tshirt',
        colorCode: '#E8D5B7',
      ),
      Category(
        id: 3,
        name: 'Faldas',
        description: 'Faldas cortas y largas',
        iconName: 'dress',
        colorCode: '#98E4D6',
      ),
      Category(
        id: 4,
        name: 'Pantalones',
        description: 'Pantalones y jeans',
        iconName: 'pants',
        colorCode: '#2E2E2E',
      ),
      Category(
        id: 5,
        name: 'Accesorios',
        description: 'Bolsos, joyas y más',
        iconName: 'handbag',
        colorCode: '#DAA520',
      ),
    ];
  }

  // Datos simulados de productos
  static List<Product> getProducts() {
    final categories = getCategories();
    
    return [
      Product(
        id: 1,
        name: 'Vestido Elegante Rosa',
        description: 'Hermoso vestido rosa perfecto para ocasiones especiales. Confeccionado en tela de alta calidad con un corte que favorece la figura.',
        price: 89.99,
        discountPrice: 67.49,
        imageUrl: 'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Vestido+Rosa',
        category: categories[1], // Vestidos
        rating: 4.5,
        reviewCount: 23,
        sizes: ['XS', 'S', 'M', 'L', 'XL'],
        colors: ['Rosa Pastel', 'Blanco Perla', 'Negro Elegante'],
        inStock: true,
        isFeatured: true,
        material: '95% Poliéster, 5% Elastano',
        brand: 'Boutique Elegance',
        measurements: {
          'busto': '92-96cm (M)',
          'cintura': '76-80cm (M)',
          'cadera': '100-104cm (M)',
          'largo': '120cm',
        },
        features: ['Cremallera invisible', 'Forro interior', 'Corte A-line', 'Mangas 3/4'],
        careInstructions: 'Lavar a mano en agua fría. No usar lejía. Planchar a temperatura baja.',
        stockQuantity: 15,
        images: [
          'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Vestido+Rosa+1',
          'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Vestido+Rosa+2',
          'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Vestido+Rosa+3',
        ],
      ),
      Product(
        id: 2,
        name: 'Blusa Casual Beige',
        description: 'Blusa casual perfecta para el día a día. Material cómodo y transpirable con un diseño versátil.',
        price: 45.50,
        imageUrl: 'https://via.placeholder.com/300x400/E8D5B7/FFFFFF?text=Blusa+Beige',
        category: categories[2], // Blusas
        rating: 4.2,
        reviewCount: 15,
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Beige Dorado', 'Blanco Crema', 'Azul Cielo'],
        inStock: true,
        isFeatured: true,
        material: '100% Algodón Orgánico',
        brand: 'Casual Chic',
        measurements: {
          'busto': '88-92cm (M)',
          'largo': '65cm',
          'manga': '58cm',
          'hombro': '38cm',
        },
        features: ['Cuello en V', 'Mangas largas', 'Botones de nacar', 'Corte relajado'],
        careInstructions: 'Lavar en máquina a 30°C. Planchar a temperatura media.',
        stockQuantity: 25,
        images: [
          'https://via.placeholder.com/300x400/E8D5B7/FFFFFF?text=Blusa+Beige+1',
          'https://via.placeholder.com/300x400/E8D5B7/FFFFFF?text=Blusa+Beige+2',
        ],
      ),
      Product(
        id: 3,
        name: 'Falda Midi Elegante',
        description: 'Falda midi de corte clásico, ideal para looks formales y casuales. Tela de alta calidad que no se arruga.',
        price: 65.00,
        imageUrl: 'https://via.placeholder.com/300x400/2E2E2E/FFFFFF?text=Falda+Negro',
        category: categories[3], // Faldas
        rating: 4.8,
        reviewCount: 31,
        sizes: ['XS', 'S', 'M', 'L'],
        colors: ['Negro Profundo', 'Gris Oxford', 'Azul Marino'],
        inStock: true,
        isFeatured: true,
        material: '70% Lana, 30% Poliéster',
        brand: 'Office Style',
        measurements: {
          'cintura': '70-74cm (M)',
          'cadera': '96-100cm (M)',
          'largo': '75cm',
          'abertura': '15cm lateral',
        },
        features: ['Cremallera lateral', 'Forro completo', 'Bolsillos ocultos', 'Corte lápiz'],
        careInstructions: 'Limpieza en seco recomendada. Planchar con paño protector.',
        stockQuantity: 12,
        images: [
          'https://via.placeholder.com/300x400/2E2E2E/FFFFFF?text=Falda+Negro+1',
          'https://via.placeholder.com/300x400/2E2E2E/FFFFFF?text=Falda+Negro+2',
        ],
      ),
      Product(
        id: 4,
        name: 'Blusa Estampada Floral',
        description: 'Blusa con hermoso estampado floral, perfecta para la primavera. Corte relajado y cómodo.',
        price: 52.00,
        discountPrice: 39.00,
        imageUrl: 'https://via.placeholder.com/300x400/98E4D6/FFFFFF?text=Blusa+Floral',
        category: categories[2], // Blusas
        rating: 4.3,
        reviewCount: 18,
        sizes: ['S', 'M', 'L'],
        colors: ['Floral Rosa', 'Floral Azul'],
        inStock: true,
        isFeatured: false,
      ),
      Product(
        id: 5,
        name: 'Vestido Maxi Bohemio',
        description: 'Vestido maxi de estilo bohemio, ideal para vacaciones. Tela fluida y cómoda con detalles únicos.',
        price: 95.00,
        imageUrl: 'https://via.placeholder.com/300x400/DAA520/FFFFFF?text=Vestido+Maxi',
        category: categories[1], // Vestidos
        rating: 4.7,
        reviewCount: 27,
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Dorado', 'Terracota', 'Verde'],
        inStock: true,
        isFeatured: true,
      ),
      Product(
        id: 6,
        name: 'Pantalón Formal Negro',
        description: 'Pantalón formal de corte recto, perfecto para la oficina. Tela stretch que brinda comodidad todo el día.',
        price: 75.00,
        imageUrl: 'https://via.placeholder.com/300x400/000000/FFFFFF?text=Pantalon+Negro',
        category: categories[4], // Pantalones
        rating: 4.1,
        reviewCount: 12,
        sizes: ['XS', 'S', 'M', 'L', 'XL'],
        colors: ['Negro Profundo', 'Gris Oxford', 'Azul Marino'],
        inStock: false,
        isFeatured: false,
        material: '68% Poliéster, 30% Viscosa, 2% Elastano',
        brand: 'Office Pro',
        measurements: {
          'cintura': '76-80cm (M)',
          'cadera': '100-104cm (M)',
          'largo': '105cm',
          'tiro': '28cm',
        },
        features: ['Tela stretch', 'Bolsillos laterales', 'Pinzas frontales', 'Cierre de botón'],
        careInstructions: 'Lavar en máquina a 30°C. No usar secadora.',
        stockQuantity: 0,
        images: [
          'https://via.placeholder.com/300x400/000000/FFFFFF?text=Pantalon+Negro+1',
        ],
      ),
      Product(
        id: 7,
        name: 'Bolso de Mano Elegante',
        description: 'Bolso de mano en cuero sintético de alta calidad. Perfecto para complementar cualquier outfit elegante.',
        price: 85.00,
        discountPrice: 68.00,
        imageUrl: 'https://via.placeholder.com/300x400/DAA520/FFFFFF?text=Bolso+Dorado',
        category: categories[5], // Accesorios
        rating: 4.6,
        reviewCount: 41,
        sizes: ['Único'],
        colors: ['Dorado', 'Negro', 'Marrón'],
        inStock: true,
        isFeatured: true,
        material: '100% Cuero Sintético',
        brand: 'Luxe Accessories',
        measurements: {
          'ancho': '30cm',
          'alto': '20cm',
          'profundidad': '12cm',
          'asa': '25cm',
        },
        features: ['Cierre magnético', 'Compartimento principal', 'Bolsillo interior', 'Asa ajustable'],
        careInstructions: 'Limpiar con paño húmedo. No exponer al agua.',
        stockQuantity: 8,
        images: [
          'https://via.placeholder.com/300x400/DAA520/FFFFFF?text=Bolso+Dorado+1',
          'https://via.placeholder.com/300x400/DAA520/FFFFFF?text=Bolso+Dorado+2',
        ],
      ),
      Product(
        id: 8,
        name: 'Vestido Casual Floral',
        description: 'Vestido casual con estampado floral, perfecto para días soleados. Corte suelto y cómodo.',
        price: 72.00,
        imageUrl: 'https://via.placeholder.com/300x400/98E4D6/FFFFFF?text=Vestido+Floral',
        category: categories[1], // Vestidos
        rating: 4.4,
        reviewCount: 29,
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Floral Verde', 'Floral Rosa', 'Floral Azul'],
        inStock: true,
        isFeatured: false,
        material: '100% Algodón',
        brand: 'Summer Breeze',
        measurements: {
          'busto': '90-94cm (M)',
          'cintura': 'Libre',
          'cadera': 'Libre',
          'largo': '95cm',
        },
        features: ['Estampado floral', 'Mangas cortas', 'Corte A-line', 'Cuello redondo'],
        careInstructions: 'Lavar a mano en agua fría. Secar a la sombra.',
        stockQuantity: 18,
        images: [
          'https://via.placeholder.com/300x400/98E4D6/FFFFFF?text=Vestido+Floral+1',
        ],
      ),
      Product(
        id: 9,
        name: 'Jean Skinny Azul',
        description: 'Jean skinny de corte moderno en denim stretch. Diseño versátil para cualquier ocasión.',
        price: 89.00,
        discountPrice: 71.20,
        imageUrl: 'https://via.placeholder.com/300x400/4169E1/FFFFFF?text=Jean+Azul',
        category: categories[4], // Pantalones
        rating: 4.7,
        reviewCount: 56,
        sizes: ['24', '26', '28', '30', '32'],
        colors: ['Azul Clásico', 'Azul Desgastado', 'Negro'],
        inStock: true,
        isFeatured: true,
        material: '98% Algodón, 2% Elastano',
        brand: 'Denim Co.',
        measurements: {
          'cintura': '70-74cm (28)',
          'cadera': '94-98cm (28)',
          'largo': '100cm',
          'tiro': '25cm',
        },
        features: ['Corte skinny', 'Tela stretch', '5 bolsillos', 'Cierre de botón y cremallera'],
        careInstructions: 'Lavar del revés en agua fría. No usar lejía.',
        stockQuantity: 22,
        images: [
          'https://via.placeholder.com/300x400/4169E1/FFFFFF?text=Jean+Azul+1',
          'https://via.placeholder.com/300x400/4169E1/FFFFFF?text=Jean+Azul+2',
        ],
      ),
      Product(
        id: 10,
        name: 'Blusa de Seda Luxury',
        description: 'Blusa en seda natural con acabados de lujo. Ideal para ocasiones especiales y looks elegantes.',
        price: 125.00,
        imageUrl: 'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Blusa+Seda',
        category: categories[2], // Blusas
        rating: 4.9,
        reviewCount: 34,
        sizes: ['XS', 'S', 'M', 'L'],
        colors: ['Rosa Pálido', 'Crema', 'Champagne'],
        inStock: true,
        isFeatured: true,
        material: '100% Seda Natural',
        brand: 'Silk & Style',
        measurements: {
          'busto': '86-90cm (M)',
          'largo': '62cm',
          'manga': '60cm',
          'hombro': '36cm',
        },
        features: ['Seda natural', 'Cuello lazo', 'Mangas largas', 'Botones de nacar'],
        careInstructions: 'Limpieza en seco únicamente. No planchar directamente.',
        stockQuantity: 6,
        images: [
          'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Blusa+Seda+1',
          'https://via.placeholder.com/300x400/F8BBD9/FFFFFF?text=Blusa+Seda+2',
        ],
      ),
    ];
  }

  // Obtener productos por categoría
  static List<Product> getProductsByCategory(int categoryId) {
    final products = getProducts();
    if (categoryId == 0) return products; // Todos
    return products.where((product) => product.category.id == categoryId).toList();
  }

  // Obtener productos destacados
  static List<Product> getFeaturedProducts() {
    return getProducts().where((product) => product.isFeatured).toList();
  }

  // Obtener productos con descuento
  static List<Product> getDiscountedProducts() {
    return getProducts().where((product) => product.hasDiscount).toList();
  }

  // Buscar productos
  static List<Product> searchProducts(String query) {
    final products = getProducts();
    if (query.isEmpty) return products;
    
    final lowerQuery = query.toLowerCase();
    return products.where((product) => 
      product.name.toLowerCase().contains(lowerQuery) ||
      product.description.toLowerCase().contains(lowerQuery) ||
      product.category.name.toLowerCase().contains(lowerQuery)
    ).toList();
  }
}