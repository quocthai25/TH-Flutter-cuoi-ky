class API {
  static const String baseUrl = 'https://api.escuelajs.co/api/v1';
  static const String productList = '$baseUrl/products';
  static const String createProduct = '$baseUrl/products';
  static String deleteProduct(int id) => '$baseUrl/products/$id';
  static String updateProduct(int id) => '$baseUrl/products/$id';
}
