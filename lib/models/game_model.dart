class Game {
  final String name;
  final String imageUrl;
  final String developer;
  final String? label; 

  const Game({
    required this.name, 
    required this.imageUrl, 
    required this.developer,
    this.label,
  });
}